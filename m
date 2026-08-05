From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: fix build on darwin
Date: Wed, 05 Aug 2026 16:39:36 +0000
Message-ID: <548583.rc3722357136@nixpkgs.nixlore.dev>
In-Reply-To: <548583.patch.c4ecf0e51d94@nixpkgs.nixlore.dev>
References: <548583@nixpkgs.nixlore.dev> <548583.patch.c4ecf0e51d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548583#discussion_r3722357136
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shotcut/package.nix b/pkgs/by-name/sh/shotcut/package.nix
> @@ -38,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      SDL2
> -    frei0r
> +    (frei0r.override { opencv = opencv4.override { ffmpeg-headless = ffmpeg; }; })

ditto
