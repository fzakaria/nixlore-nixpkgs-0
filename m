From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed: Update meta.changelog url
Date: Thu, 13 Aug 2026 15:39:00 +0000
Message-ID: <514399.rc3776787412@nixpkgs.nixlore.dev>
In-Reply-To: <514399.rc3155168447@nixpkgs.nixlore.dev>
References: <514399@nixpkgs.nixlore.dev> <514399.rc3155168447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514399#discussion_r3776787412
X-GitHub-Login: SuperSandro2000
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

Yes
