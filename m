From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashcards: init at 0-unstable-2025-10-11
Date: Thu, 16 Jul 2026 15:54:19 +0000
Message-ID: <453073.rc3596972410@nixpkgs.nixlore.dev>
In-Reply-To: <453073.patch.eff54c0ad5a4@nixpkgs.nixlore.dev>
References: <453073@nixpkgs.nixlore.dev> <453073.patch.eff54c0ad5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453073#discussion_r3596972410
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hashcards/package.nix b/pkgs/by-name/ha/hashcards/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pkg-config,
> +  openssl,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "hashcards";
> +  version = "0-unstable-2025-10-11";

There is also a stable release now (0.3.1)
