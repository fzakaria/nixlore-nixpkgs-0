From: "catuhana" <catuhana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: fix incorrect changelogs
Date: Fri, 01 May 2026 14:48:53 +0000
Message-ID: <514921.rc3173629426@nixpkgs.nixlore.dev>
In-Reply-To: <514921.patch.d4f1ae750bdb@nixpkgs.nixlore.dev>
References: <514921@nixpkgs.nixlore.dev> <514921.patch.d4f1ae750bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514921#discussion_r3173629426
X-GitHub-Login: catuhana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
> @@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
>        Command line Git is required.
>      '';
>      homepage = "https://www.syntevo.com/smartgit/";
> -    changelog = "https://www.syntevo.com/smartgit/changelog-${lib.versions.majorMinor finalAttrs.version}.txt";
> +    changelog = "https://www.smartgit.dev/changelogs/changelog-24.1.txt";

Version is hard-coded.
