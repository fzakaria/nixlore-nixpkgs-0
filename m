From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa: unstable-2023-11-29 -> 0.3.6
Date: Tue, 22 Jul 2025 10:03:37 +0000
Message-ID: <427407.rc2221980022@nixpkgs.nixlore.dev>
In-Reply-To: <427407@nixpkgs.nixlore.dev>
References: <427407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427407#discussion_r2221980022
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-rust/package.nix b/pkgs/by-name/ha/hayabusa-rust/package.nix
> @@ -8,18 +8,18 @@
>  }:
>  
>  rustPlatform.buildRustPackage {
> -  pname = "hayabusa";
> -  version = "unstable-2023-11-29";
> +  pname = "hayabusa-rust";
> +  version = "0-unstable-2025-04-23";

How about using the latest tag instead? It's from April 2025.
