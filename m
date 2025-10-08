From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: fix cmake 4 for mgba
Date: Wed, 08 Oct 2025 10:41:22 +0000
Message-ID: <449851.rc2413425500@nixpkgs.nixlore.dev>
In-Reply-To: <449851.patch.41f7858f5520@nixpkgs.nixlore.dev>
References: <449851@nixpkgs.nixlore.dev> <449851.patch.41f7858f5520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449851#discussion_r2413425500
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
> @@ -34,8 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "mgba-emu";
>      repo = "mgba";
> -    tag = finalAttrs.version;
> -    hash = "sha256-Za2o06odeisnrE3i7w54OeaPXHscZAaD1+EXii7bnuk=";
> +    rev = "e95b81f1f7b95161fbda81fa5e931e3bcb193ccf";

you must also change `version` value to the `NNN-unstable-YYYY-MM-DD` format (substitute latest tag and year-month-date of the commit you're using)
