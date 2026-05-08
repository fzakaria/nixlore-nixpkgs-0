From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-qs: 0.0.10 -> 0.0.12
Date: Fri, 08 May 2026 21:37:27 +0000
Message-ID: <505125.rc3211500064@nixpkgs.nixlore.dev>
In-Reply-To: <505125.patch.3e8e73b859a0@nixpkgs.nixlore.dev>
References: <505125@nixpkgs.nixlore.dev> <505125.patch.3e8e73b859a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505125#discussion_r3211500064
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-qs/package.nix b/pkgs/by-name/no/noctalia-qs/package.nix
> @@ -74,11 +70,11 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "DISTRIBUTOR_DEBUGINFO_AVAILABLE" true)
>      (lib.cmakeFeature "INSTALL_QML_PREFIX" qt6.qtbase.qtQmlPrefix)
>      (lib.cmakeFeature "GIT_REVISION" "tag-v${finalAttrs.version}")
> +    (lib.cmakeBool "NIX_STORE_DIR_SKIP_WATCH" true)
> +    (lib.cmakeFeature "NIX_STORE_DIR" builtins.storeDir)

nice
