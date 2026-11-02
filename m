From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tine-outliner: init at 0.9.2
Date: Mon, 02 Nov 2026 18:50:34 +0000
Message-ID: <581800.rc4446408306@nixpkgs.nixlore.dev>
In-Reply-To: <581800.patch.9f0fbb7f5499@nixpkgs.nixlore.dev>
References: <581800@nixpkgs.nixlore.dev> <581800.patch.9f0fbb7f5499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581800#discussion_r4446408306
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tine-outliner/package.nix b/pkgs/by-name/ti/tine-outliner/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "tine-outliner";
> +  version = "0.8.4";
> +
> +  buildFeatures = [ "custom-protocol" ];
> +  doCheck = false;

Put a short comment explaining why you're skipping tests.
