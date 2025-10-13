From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: fix cmake 4 for mgba
Date: Mon, 13 Oct 2025 10:01:12 +0000
Message-ID: <449851.rc2425776784@nixpkgs.nixlore.dev>
In-Reply-To: <449851.rc2415054075@nixpkgs.nixlore.dev>
References: <449851@nixpkgs.nixlore.dev> <449851.rc2415054075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449851#discussion_r2425776784
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
> @@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ];
>  
>    cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")

applied by amending the commit
