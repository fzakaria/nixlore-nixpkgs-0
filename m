From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Fri, 14 Aug 2026 11:16:26 +0000
Message-ID: <510274.rc3783219343@nixpkgs.nixlore.dev>
In-Reply-To: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3783219343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -99,39 +96,38 @@ buildGoModule (
> [...]
>  
>      meta = {
>        mainProgram = "stash";
>        description = "Organizer for your adult videos/images";
>        license = lib.licenses.agpl3Only;
>        homepage = "https://stashapp.cc/";
> -      changelog = "https://github.com/stashapp/stash/blob/v${finalAttrs.version}/ui/v2.5/src/docs/en/Changelog/v${lib.versions.major finalAttrs.version}${lib.versions.minor finalAttrs.version}0.md";
> +      changelog = "https://github.com/stashapp/stash/releases/tag/v${finalAttrs.version}";

```suggestion
      changelog = "https://github.com/stashapp/stash/releases/tag/${finalAttrs.src.tag}";
```
