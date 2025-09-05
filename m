From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle: mirror libglvnd library names
Date: Fri, 05 Sep 2025 11:51:40 +0000
Message-ID: <440054.rc2324889517@nixpkgs.nixlore.dev>
In-Reply-To: <440054.patch.a355fa78f3ad@nixpkgs.nixlore.dev>
References: <440054@nixpkgs.nixlore.dev> <440054.patch.a355fa78f3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440054#discussion_r2324889517
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
> @@ -95,6 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # On darwin during linking:
>      # clang++: error: argument unused during compilation: '-stdlib=libc++'
>      "treat_warnings_as_errors=false"
> +    "angle_egl_extension=\"${shlExt}.1.1.0\""
> +    "angle_glesv2_extension=\"${shlExt}.2.1.0\""

Are these numbers something we need to keep updated by hand? e.g. `2.1.0`
