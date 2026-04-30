From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envio: 0.6.1 -> 0.7.0; add nix-update-script
Date: Thu, 30 Apr 2026 00:45:30 +0000
Message-ID: <514162.rc3165023620@nixpkgs.nixlore.dev>
In-Reply-To: <514162.patch.edade6413541@nixpkgs.nixlore.dev>
References: <514162@nixpkgs.nixlore.dev> <514162.patch.edade6413541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514162#discussion_r3165023620
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envio/package.nix b/pkgs/by-name/en/envio/package.nix
> @@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    meta = {
>      homepage = "https://envio-cli.github.io/home";
> -    changelog = "https://github.com/envio-cli/envio/blob/${finalAttrs.version}/CHANGELOG.md";
> +    changelog = "https://github.com/envio-cli/envio/blob/v${finalAttrs.version}/CHANGELOG.md";

Owner name has been changed to `humblepenguinn`.
I remove it from https://github.com/NixOS/nixpkgs/pull/514908 to avoid conflicts.
