From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: avoid build failure with large activation script
Date: Sat, 27 Dec 2025 13:26:44 +0000
Message-ID: <474379.c3693977315@nixpkgs.nixlore.dev>
In-Reply-To: <474379@nixpkgs.nixlore.dev>
References: <474379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474379#issuecomment-3693977315
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gaelj could you give this a try to fix your issue with age-nix? It should be a less invasive solution than #433509 without the risk of subtle issues due to subshells.

Hey @r-vdp - huge thanks for not having forgotten about my little problem!

So yes, this PR seems to do the trick for me. I still have a giant activation script on one of my hosts and it built successfully.
