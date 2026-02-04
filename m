From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: make manifest discovery deterministic
Date: Wed, 04 Feb 2026 20:57:58 +0000
Message-ID: <486983.rc2765949258@nixpkgs.nixlore.dev>
In-Reply-To: <486983.rc2765755548@nixpkgs.nixlore.dev>
References: <486983@nixpkgs.nixlore.dev> <486983.rc2765755548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486983#discussion_r2765949258
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -173,7 +173,11 @@ def get_manifest_metadata(manifest_path: Path) -> dict[str, Any]:
>  
>  
>  def try_get_crate_manifest_path_from_mainfest_path(manifest_path: Path, crate_name: str) -> Path | None:

Done — fixed the `mainfest` → `manifest` typo in the helper name and its call sites
