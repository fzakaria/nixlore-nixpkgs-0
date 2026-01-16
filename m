From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] COSMIC stable 1.0.2
Date: Fri, 16 Jan 2026 07:25:49 +0000
Message-ID: <479925.rc2697308944@nixpkgs.nixlore.dev>
In-Reply-To: <479925.rc2693389453@nixpkgs.nixlore.dev>
References: <479925@nixpkgs.nixlore.dev> <479925.rc2693389453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479925#discussion_r2697308944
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

Actually never mind, this is automatically set by the `libcosmicAppHook`.
https://github.com/NixOS/nixpkgs/blob/ea27ed76400eaf70745dedbe0f22031425980bd9/pkgs/by-name/li/libcosmicAppHook/libcosmic-app-hook.sh#L9-L14
