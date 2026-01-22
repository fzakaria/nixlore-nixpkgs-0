From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix dylib linking of the Darwin build
Date: Thu, 22 Jan 2026 01:47:10 +0000
Message-ID: <482504.c3782038115@nixpkgs.nixlore.dev>
In-Reply-To: <482504@nixpkgs.nixlore.dev>
References: <482504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482504#issuecomment-3782038115
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested each binary in the package, and most seem to work, but some of the `*.so` of the Python scripts still have unfixed paths. I'm investigating.
