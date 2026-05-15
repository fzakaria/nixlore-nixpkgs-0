From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telemt: skip flaky tests
Date: Fri, 15 May 2026 16:37:16 +0000
Message-ID: <519998.rc3249613537@nixpkgs.nixlore.dev>
In-Reply-To: <519998.rc3249570897@nixpkgs.nixlore.dev>
References: <519998@nixpkgs.nixlore.dev> <519998.rc3249570897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519998#discussion_r3249613537
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
> @@ -16,10 +16,18 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-x5/SLSlYeGx40oXj/I/5zvyTNgSBwKsA33OwVIq9LGw=";
>  
> +  checkFlags = [

Yep, otherwise it will fail --> https://hydra.nixos.org/build/328901572
