From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: python2 setuptools sdist
Date: Wed, 21 Jan 2026 13:22:41 +0000
Message-ID: <482275.c3778116488@nixpkgs.nixlore.dev>
In-Reply-To: <482275@nixpkgs.nixlore.dev>
References: <482275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482275#issuecomment-3778116488
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we *could* put energy into making this reproducible, I think it would be more productive to focus on migrating away from Python 2. This is tracked more generally in #479927.

In the case of the build closure of the graphical ISO, the python2 dependency comes from resholve. Resholve depends on the Oil OSH code which relies on Python 2, though there might be some movement towards fixing that (https://github.com/abathur/resholve/issues/112). There is also some progress towards this mentioned in the comments below https://github.com/NixOS/nixpkgs/issues/479927 .
