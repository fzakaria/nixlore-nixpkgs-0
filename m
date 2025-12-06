From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: add wrapGAppsHook3
Date: Sat, 06 Dec 2025 03:56:34 +0000
Message-ID: <465127.rc2594489524@nixpkgs.nixlore.dev>
In-Reply-To: <465127.patch.77d4a8c5beb2@nixpkgs.nixlore.dev>
References: <465127@nixpkgs.nixlore.dev> <465127.patch.77d4a8c5beb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465127#discussion_r2594489524
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
> @@ -70,6 +71,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      pkg-config
>      qt6.wrapQtAppsHook
> +    wrapGAppsHook3

2
