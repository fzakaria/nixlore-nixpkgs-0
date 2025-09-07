From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: 0.12.0 -> 0.13.0-unstable-2025-09-07
Date: Sun, 07 Sep 2025 12:07:16 +0000
Message-ID: <440897.rc2328656125@nixpkgs.nixlore.dev>
In-Reply-To: <440897.patch.2484072e004a@nixpkgs.nixlore.dev>
References: <440897@nixpkgs.nixlore.dev> <440897.patch.2484072e004a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440897#discussion_r2328656125
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
> @@ -15,26 +15,19 @@
> [...]
> -  # remove if updating to rust 1.85
> -  postPatch = ''
> -    substituteInPlace Cargo.toml \
> -      --replace-fail "[package]" ''$'cargo-features = ["edition2024"]\n[package]' \
> -      --replace-fail 'rust-version = "1.85"' ""
> -  '';
> -
>    # remove if updating to rust 1.85

I know it's unrelated, so this comment is not blocking, but if you could remove this one too that'd be great 😄
