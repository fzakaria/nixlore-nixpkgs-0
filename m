From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchtitan: add missing test dependency expecttest
Date: Mon, 06 Jul 2026 15:45:54 +0000
Message-ID: <538987.rc3530200030@nixpkgs.nixlore.dev>
In-Reply-To: <538987.rc3530166544@nixpkgs.nixlore.dev>
References: <538987@nixpkgs.nixlore.dev> <538987.rc3530166544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538987#discussion_r3530200030
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchtitan/default.nix b/pkgs/development/python-modules/torchtitan/default.nix
> @@ -20,6 +20,7 @@
>    tyro,
>  
>    # tests
> +  expecttest,

Oops. Fixed.
