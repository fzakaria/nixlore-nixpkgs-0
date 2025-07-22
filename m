From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa: unstable-2023-11-29 -> 0.3.6
Date: Tue, 22 Jul 2025 11:10:34 +0000
Message-ID: <427407.rc2222198248@nixpkgs.nixlore.dev>
In-Reply-To: <427407.rc2222189163@nixpkgs.nixlore.dev>
References: <427407@nixpkgs.nixlore.dev> <427407.rc2222189163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427407#discussion_r2222198248
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-rust/package.nix b/pkgs/by-name/ha/hayabusa-rust/package.nix
> @@ -7,19 +7,19 @@
> [...]
> +  version = "0.3.6";
>  
>    src = fetchFromGitHub {
>      owner = "notarin";
>      repo = "hayabusa";
> -    rev = "306167c632173f6633e51c5610fe32af7718ec25";
> -    hash = "sha256-e2zoVIhxcE9cUypi8Uzz3YZe2JvIaEVuWOGpqHVtxn8=";
> +    rev = "v${finalAttrs.version}";

Fixed
