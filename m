From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gegl: 0.4.68 -> 0.4.70
Date: Sun, 31 May 2026 20:20:55 +0000
Message-ID: <526475.rc3330876175@nixpkgs.nixlore.dev>
In-Reply-To: <526475.rc3330851791@nixpkgs.nixlore.dev>
References: <526475@nixpkgs.nixlore.dev> <526475.rc3330851791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526475#discussion_r3330876175
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gegl/package.nix b/pkgs/by-name/ge/gegl/package.nix
> @@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://github.com/NixOS/nixpkgs/pull/73586
>      "-Djasper=disabled"
>      # Selecting platform default is broken by -Dauto_features.

Indeed. See https://gitlab.gnome.org/GNOME/gegl/-/commit/5c577e88cecdb17a6d7c461f3feb18a074322cf1, https://gitlab.gnome.org/GNOME/babl/-/merge_requests/82 and https://gitlab.gnome.org/GNOME/gegl/-/merge_requests/256 for details.
