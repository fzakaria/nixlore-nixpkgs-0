From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gegl: 0.4.68 -> 0.4.70
Date: Sun, 31 May 2026 20:00:43 +0000
Message-ID: <526475.rc3330851791@nixpkgs.nixlore.dev>
In-Reply-To: <526475.patch.09b3335ed413@nixpkgs.nixlore.dev>
References: <526475@nixpkgs.nixlore.dev> <526475.patch.09b3335ed413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526475#discussion_r3330851791
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gegl/package.nix b/pkgs/by-name/ge/gegl/package.nix
> @@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://github.com/NixOS/nixpkgs/pull/73586
>      "-Djasper=disabled"
>      # Selecting platform default is broken by -Dauto_features.

This comment is no longer relevant. Maybe we can leave it to platform-default even.
