From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tsduck: 3.40-4165 -> 3.41-4299
Date: Sat, 09 Aug 2025 09:44:58 +0000
Message-ID: <432115.rc2264635765@nixpkgs.nixlore.dev>
In-Reply-To: <432115.patch.7d7691eb2ab9@nixpkgs.nixlore.dev>
References: <432115@nixpkgs.nixlore.dev> <432115.patch.7d7691eb2ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432115#discussion_r2264635765
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsduck/package.nix b/pkgs/by-name/ts/tsduck/package.nix
> @@ -67,13 +71,15 @@ stdenv.mkDerivation (finalAttrs: {
>      "NOVATEK=1"
>      "SYSPREFIX=/"
>      "SYSROOT=${placeholder "out"}"
> +    "RIST_DONE=1"
> +    "SRT_DONE=1"

same here: if required by the new version, same commit, if not -- separate one
