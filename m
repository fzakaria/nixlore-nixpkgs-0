From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost: add .patch files for user limit and banner removal
Date: Mon, 25 May 2026 15:13:51 +0000
Message-ID: <522925.rc3298872169@nixpkgs.nixlore.dev>
In-Reply-To: <522925.patch.fc9f1c91b2a2@nixpkgs.nixlore.dev>
References: <522925@nixpkgs.nixlore.dev> <522925.patch.fc9f1c91b2a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522925#discussion_r3298872169
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -13,7 +13,8 @@
>    nixosTests,
>  
>    latestVersionInfo ? null,
> -  versionInfo ? {
> +  versionInfo ? ,

Looks like invalid syntax? And maybe we should do `removeUserLimit` and `removeFreeBadge` separately, both `? false`
