From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: add update script for r-ryantm
Date: Tue, 13 Jan 2026 16:33:27 +0000
Message-ID: <475512.rc2687182354@nixpkgs.nixlore.dev>
In-Reply-To: <475512.rc2687158620@nixpkgs.nixlore.dev>
References: <475512@nixpkgs.nixlore.dev> <475512.rc2687158620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475512#discussion_r2687182354
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
> @@ -28,7 +28,7 @@
>  let
>    rootSrc = stdenv.mkDerivation {
>      pname = "iEDA-src";
> -    version = "2025-12-16";
> +    version = "0.1.0-unstable-2025-12-16";

However, the latest tag upstream is 0.1.0, so I used 0.1.* here.

https://github.com/user-attachments/assets/6946a1ae-beaf-4a2c-842c-70709cfcaa04
