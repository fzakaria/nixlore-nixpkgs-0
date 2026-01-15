From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] COSMIC stable 1.0.2
Date: Thu, 15 Jan 2026 08:23:36 +0000
Message-ID: <479925.rc2693410080@nixpkgs.nixlore.dev>
In-Reply-To: <479925.rc2693389453@nixpkgs.nixlore.dev>
References: <479925@nixpkgs.nixlore.dev> <479925.rc2693389453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479925#discussion_r2693410080
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
> @@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    cargoHash = "sha256-4yRBgFrH4RBpuvChTED+ynx+PyFumoT2Z+R1gXxF4Xc=";
>  
>    env = {
> -    VERGEN_GIT_COMMIT_DATE = "2025-12-31";
> +    VERGEN_GIT_COMMIT_DATE = "2026-01-14";

Upstream hasn't made the intention for this VERGEN variable clear but I infer that it is there to inform the users that the version they use was tagged on this specific date.
