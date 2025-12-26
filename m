From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.3 -> 2.4.4
Date: Fri, 26 Dec 2025 14:08:58 +0000
Message-ID: <472644.rc2648293747@nixpkgs.nixlore.dev>
In-Reply-To: <472644.rc2648257832@nixpkgs.nixlore.dev>
References: <472644@nixpkgs.nixlore.dev> <472644.rc2648257832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472644#discussion_r2648293747
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
> @@ -31,7 +30,7 @@ rustPlatform.buildRustPackage {
>    inherit version src meta;
>    pname = "${pname}-unwrapped";
>  
> -  cargoRoot = "src-tauri";
> +  cargoRoot = ".";

Yes, I'll remove it
