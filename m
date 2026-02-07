From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ue4demos: drop
Date: Sat, 07 Feb 2026 10:50:59 +0000
Message-ID: <487442.rc2777416385@nixpkgs.nixlore.dev>
In-Reply-To: <487442.rc2776775450@nixpkgs.nixlore.dev>
References: <487442@nixpkgs.nixlore.dev> <487442.rc2776775450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487442#discussion_r2777416385
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ue4demos/default.nix b/pkgs/games/ue4demos/default.nix
> @@ -19,7 +19,10 @@ let
>    buildDemo =
>      { name, src }:
>      stdenv.mkDerivation rec {
> -      inherit name src;
> +      pname = name;
> +      inherit (lib.trivial) version;

any ideas?
