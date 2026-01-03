From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: use wrapGAppsHook3 instead of manual wrapping
Date: Sat, 03 Jan 2026 09:39:31 +0000
Message-ID: <476093.rc2658827315@nixpkgs.nixlore.dev>
In-Reply-To: <476093.rc2658824618@nixpkgs.nixlore.dev>
References: <476093@nixpkgs.nixlore.dev> <476093.rc2658824618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476093#discussion_r2658827315
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picoscope/package.nix b/pkgs/by-name/pi/picoscope/package.nix
> @@ -57,6 +57,7 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [
>      dpkg
>      makeWrapper
> +    wrapGAppsHook3

sry that i haven't checked it, i will update the commit later.
