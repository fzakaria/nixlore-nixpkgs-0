From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchtitan: add missing test dependency expecttest
Date: Mon, 06 Jul 2026 15:40:53 +0000
Message-ID: <538987.rc3530166544@nixpkgs.nixlore.dev>
In-Reply-To: <538987.patch.a386bfeb1819@nixpkgs.nixlore.dev>
References: <538987@nixpkgs.nixlore.dev> <538987.patch.a386bfeb1819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538987#discussion_r3530166544
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchtitan/default.nix b/pkgs/development/python-modules/torchtitan/default.nix
> @@ -20,6 +20,7 @@
>    tyro,
>  
>    # tests
> +  expecttest,

Commit message at the end of it says `torchtitan` instead of `expecttest`.
