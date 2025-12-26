From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.3 -> 2.4.4
Date: Fri, 26 Dec 2025 16:16:01 +0000
Message-ID: <472644.rc2648417031@nixpkgs.nixlore.dev>
In-Reply-To: <472644.patch.4fe2d38837c9@nixpkgs.nixlore.dev>
References: <472644@nixpkgs.nixlore.dev> <472644.patch.4fe2d38837c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472644#discussion_r2648417031
X-GitHub-Login: Prince213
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

Do we still need this?
