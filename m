From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Mon, 18 May 2026 16:05:50 +0000
Message-ID: <521373.rc3260347447@nixpkgs.nixlore.dev>
In-Reply-To: <521373.patch.3ca34d25fce6@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev> <521373.patch.3ca34d25fce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#discussion_r3260347447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
> @@ -3,14 +3,22 @@
> [...]
>    cargo,
>    gitMinimal,
>    nix-prefetch-git,
>    cacert,
>  }:
>  
>  let
> +  python = python3.override {

Would be good to also add the commit message as a comment here
