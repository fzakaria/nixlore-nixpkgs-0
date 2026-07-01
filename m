From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canopy: init at 0.2.3
Date: Wed, 01 Jul 2026 10:15:54 +0000
Message-ID: <461838.rc3505039651@nixpkgs.nixlore.dev>
In-Reply-To: <461838.patch.2b2cf676deff@nixpkgs.nixlore.dev>
References: <461838@nixpkgs.nixlore.dev> <461838.patch.2b2cf676deff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461838#discussion_r3505039651
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canopy/package.nix b/pkgs/by-name/ca/canopy/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "canopy";
> +  version = "0-unstable-2025-11-14";

The latest release version is 0.2.3.

But in any case, I'm not sure the program has enough users to warrant inclusion in nixpkgs.
