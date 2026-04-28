From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: Fix changelog URL
Date: Tue, 28 Apr 2026 15:30:44 +0000
Message-ID: <514335.rc3155323317@nixpkgs.nixlore.dev>
In-Reply-To: <514335.rc3155187839@nixpkgs.nixlore.dev>
References: <514335@nixpkgs.nixlore.dev> <514335.rc3155187839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514335#discussion_r3155323317
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -130,9 +130,7 @@ buildNpmPackage (finalAttrs: {
>    meta = {
>      description = "P2P note-taking tool";
>      homepage = "https://anytype.io/";
> -    changelog = "https://community.anytype.io/t/anytype-desktop-${
> -      builtins.replaceStrings [ "." ] [ "-" ] (lib.versions.majorMinor finalAttrs.version)
> -    }-0-released";
> +    changelog = "https://github.com/anyproto/anytype-ts/releases/tag/v${finalAttrs.version}";

Done.
