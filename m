From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: 0.12.0 -> 0.13.0-unstable-2025-09-07
Date: Sun, 07 Sep 2025 11:36:08 +0000
Message-ID: <440897.rc2328645049@nixpkgs.nixlore.dev>
In-Reply-To: <440897.patch.2484072e004a@nixpkgs.nixlore.dev>
References: <440897@nixpkgs.nixlore.dev> <440897.patch.2484072e004a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440897#discussion_r2328645049
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
> @@ -24,11 +24,16 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-j1zgHDO5bmJAXi9KvkHqenm/QfM9DmD9yNqF6TxJ9sY=";
>    };
>  
> -  # remove if updating to rust 1.85
>    postPatch = ''
> +  # remove if updating to rust 1.85
>      substituteInPlace Cargo.toml \

This patch can be removed as we are on Rust 1.89
