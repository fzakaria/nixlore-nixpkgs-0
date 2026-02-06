From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Fri, 06 Feb 2026 10:59:52 +0000
Message-ID: <448456.c3859726129@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3859726129
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, glad it works! Yes, you need an OpenCL implementation for Davinci to work with. Either AMD's ROCm (the one you enabled right now) or Mesa's Rusticl.

As I said, Davinci's problem has been fixed upstream. You can try to get rid of the very complicated Davinci definition and remove the mesa unstable input from your flake. Then, just install davinci as usual. This should work again, at least on nixos-unstable. I don't know if it has been backported to the stable release channel.
