From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: follow some GitHub redirects for `fetchFromGitHub`
Date: Tue, 30 Jun 2026 20:30:23 +0000
Message-ID: <526007.rc3501658301@nixpkgs.nixlore.dev>
In-Reply-To: <526007.patch.fb0d1a7cd306@nixpkgs.nixlore.dev>
References: <526007@nixpkgs.nixlore.dev> <526007.patch.fb0d1a7cd306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526007#discussion_r3501658301
X-GitHub-Login: pbsds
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

```suggestion
    changelog = "https://github.com/bitwarden/sdk-sm/releases/tag/${finalAttrs.src.tag}";
```
