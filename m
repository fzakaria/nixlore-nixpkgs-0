From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {sidplayfp,libsidplayfp}: Ignore alpha & RC releases, take 2
Date: Tue, 10 Mar 2026 21:04:35 +0000
Message-ID: <497883.rc2914471101@nixpkgs.nixlore.dev>
In-Reply-To: <497883.rc2914442057@nixpkgs.nixlore.dev>
References: <497883@nixpkgs.nixlore.dev> <497883.rc2914442057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497883#discussion_r2914471101
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsidplayfp/package.nix b/pkgs/by-name/li/libsidplayfp/package.nix
> @@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
>      tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
>      updateScript = gitUpdater {
>        rev-prefix = "v";
> -      ignoredVersions = "rc$";
> +      ignoredVersions = "(a|rc)";

First alpha tag was `v[...]a`, new tag is `v[...]a2`.

https://github.com/libsidplayfp/sidplayfp/releases/tag/v3.0.0a2
