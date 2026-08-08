From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed: Update meta.changelog url
Date: Sat, 08 Aug 2026 14:28:55 +0000
Message-ID: <514399.rc3740859346@nixpkgs.nixlore.dev>
In-Reply-To: <514399.rc3155168447@nixpkgs.nixlore.dev>
References: <514399@nixpkgs.nixlore.dev> <514399.rc3155168447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514399#discussion_r3740859346
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed/package.nix b/pkgs/by-name/ze/zed/package.nix
> @@ -43,7 +43,7 @@ buildGoModule (finalAttrs: {
>    meta = {
>      description = "Novel data lake based on super-structured data";
>      homepage = "https://zed.brimdata.io";
> -    changelog = "https://github.com/brimdata/zed/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    changelog = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}/blob/v${finalAttrs.version}/CHANGELOG.md";

@knl the idea is to keep `https://github.com/brimdata/zed-archive` clickable i think.
