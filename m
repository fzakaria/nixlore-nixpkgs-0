From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uroman-rs: init at 0.7.0
Date: Sat, 09 Aug 2025 01:11:50 +0000
Message-ID: <431646.rc2264176338@nixpkgs.nixlore.dev>
In-Reply-To: <431646.patch.634c4b28a120@nixpkgs.nixlore.dev>
References: <431646@nixpkgs.nixlore.dev> <431646.patch.634c4b28a120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431646#discussion_r2264176338
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uroman-rs/package.nix b/pkgs/by-name/ur/uroman-rs/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "uroman-rs";
> +  version = "0.4.0-unstable-2025-08-05";

Let's bump to 0.4.2 now that it's available.
