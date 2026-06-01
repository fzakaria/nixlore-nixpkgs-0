From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Samba4 missing python cryptography
Date: Mon, 01 Jun 2026 05:56:09 +0000
Message-ID: <526619.c4589935033@nixpkgs.nixlore.dev>
In-Reply-To: <526619@nixpkgs.nixlore.dev>
References: <526619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526619#issuecomment-4589935033
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The git log of this PR should be:
> 
> ```
> samba: add `--version` tests for smbd, samba & samba-tool
> samba: add python3Packages.cryptography for basic samba-tool functionality
> ```
> 
> And as for the `nixos/tests/samba.nix`, I'd not modify it, as you are already testing the versions in the package which is a much more direct way.
> 
> P.S CI is failing.

Thanks for the feedback. I will restructure the commits.
