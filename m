From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: update dependencies
Date: Sun, 19 Jul 2026 17:10:11 +0000
Message-ID: <543477.rc3610993142@nixpkgs.nixlore.dev>
In-Reply-To: <543477.patch.7d349cf5dbd8@nixpkgs.nixlore.dev>
References: <543477@nixpkgs.nixlore.dev> <543477.patch.7d349cf5dbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543477#discussion_r3610993142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -53,57 +93,125 @@ stdenv.mkDerivation rec {
> [...]
> -    patchShebangs python/src/prebuild.sh
> -    patchShebangs far2l/bootstrap/view.sh
> -  '';
> -
>    cmakeFlags = [
> -    (lib.cmakeBool "TTYX" withTTYX)
> -    (lib.cmakeBool "USEWX" withGUI)
> +    # Basic plugins (always enabled by default, but can be disabled)

Maybe we should not add individual option for them to make things simpler.
