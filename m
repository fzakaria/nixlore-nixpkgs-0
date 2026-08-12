From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shadps4: 0.16.0 -> 0.17.0
Date: Wed, 12 Aug 2026 08:35:37 +0000
Message-ID: <547705.rc3764827768@nixpkgs.nixlore.dev>
In-Reply-To: <547705.patch.f03b66c61ad0@nixpkgs.nixlore.dev>
References: <547705@nixpkgs.nixlore.dev> <547705.patch.f03b66c61ad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547705#discussion_r3764827768
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
> @@ -44,6 +45,12 @@ clangStdenv.mkDerivation (finalAttrs: {
>      ./qt-paths.patch
>      # https://github.com/shadps4-emu/shadps4-qtlauncher/pull/335
>      ./version-directory.patch
> +
> +    (fetchpatch2 {

Can you add a comment and a link to an upstream issue/PR please?
