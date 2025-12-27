From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.3 -> 2.4.4
Date: Sat, 27 Dec 2025 06:00:22 +0000
Message-ID: <472644.rc2648903575@nixpkgs.nixlore.dev>
In-Reply-To: <472644.rc2648417031@nixpkgs.nixlore.dev>
References: <472644@nixpkgs.nixlore.dev> <472644.rc2648417031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472644#discussion_r2648903575
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
> @@ -31,7 +30,6 @@ rustPlatform.buildRustPackage {
>    inherit version src meta;
>    pname = "${pname}-unwrapped";
>  
> -  cargoRoot = "src-tauri";
>    buildAndTestSubdir = "src-tauri";

No, because Cargo.toml is now in the root directory of the project instead.
