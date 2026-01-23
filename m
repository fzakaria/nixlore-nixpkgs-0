From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scenic-view: use Gradle 8
Date: Fri, 23 Jan 2026 22:12:57 +0000
Message-ID: <482815.rc2723035040@nixpkgs.nixlore.dev>
In-Reply-To: <482815.rc2720855317@nixpkgs.nixlore.dev>
References: <482815@nixpkgs.nixlore.dev> <482815.rc2720855317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482815#discussion_r2723035040
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scenic-view/package.nix b/pkgs/by-name/sc/scenic-view/package.nix
> @@ -44,6 +46,14 @@ let
>  in
>  stdenv.mkDerivation rec {
>    inherit pname version src;
> +
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/JonathanGiles/scenic-view/commit/0f682bba77e9662ce860216987c94e468f5da421.patch";

Fixed, thank you 🚀
