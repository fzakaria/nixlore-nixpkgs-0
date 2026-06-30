From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: follow some GitHub redirects for `fetchFromGitHub`
Date: Tue, 30 Jun 2026 20:38:25 +0000
Message-ID: <526007.rc3501699946@nixpkgs.nixlore.dev>
In-Reply-To: <526007.rc3501658301@nixpkgs.nixlore.dev>
References: <526007@nixpkgs.nixlore.dev> <526007.rc3501658301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526007#discussion_r3501699946
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bw/bws/package.nix b/pkgs/by-name/bw/bws/package.nix
> @@ -63,7 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    meta = {
>      description = "Bitwarden Secrets Manager CLI";
>      homepage = "https://bitwarden.com/help/secrets-manager-cli/";
> -    changelog = "https://github.com/bitwarden/sdk-sm/releases/tag/${finalAttrs.src.tag}";
> +    changelog = "https://github.com/bitwarden/sdk-sm-sm/releases/tag/${finalAttrs.src.tag}";

fixed. (mb for making 2 force pushes, edited the wrong commit at first)
