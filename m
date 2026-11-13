From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nh: 4.4.2 -> 4.5.0
Date: Fri, 13 Nov 2026 12:42:35 +0000
Message-ID: <578415.rc4563377554@nixpkgs.nixlore.dev>
In-Reply-To: <578415.patch.b375382a1fa1@nixpkgs.nixlore.dev>
References: <578415@nixpkgs.nixlore.dev> <578415.patch.b375382a1fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578415#discussion_r4563377554
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -116,13 +120,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    NH_REV = finalAttrs.src.tag;
> -    LIBSQLITE3_SYS_USE_PKG_CONFIG = 1;
> -  };
> +  env.NH_REV = finalAttrs.src.rev;
>  
>    meta = {
> -    changelog = "https://github.com/nix-community/nh/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    changelog = "https://github.com/nix-community/nh/blob/${finalAttrs.src.rev}/CHANGELOG.md";

Rev here because it always exists even when src fetched from specific commit
