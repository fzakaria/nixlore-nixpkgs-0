From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Thu, 03 Sep 2026 15:37:50 +0000
Message-ID: <553326.rc3926118824@nixpkgs.nixlore.dev>
In-Reply-To: <553326.rc3926040137@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.rc3926040137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3926118824
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
> @@ -56,13 +56,15 @@ Any comments or other manual changes between these markers will be removed when
>   - Add it to `default.nix`
>  
>  ### TODO:
> - - move PyCharm overrides to a common place outside of `default.nix`
> - - package `patchSharedLibs` from `default.nix` as a hook
> - - cleanup this TODO list, especially the following points, which have been here since 2023
> + - switch builder to `extendMkDerivation` and get rid of `overrideAttrs` in IDE drvs:

Forgot to clean this up in the end, not entirely sure anymore how that sentence even ended up like that.
