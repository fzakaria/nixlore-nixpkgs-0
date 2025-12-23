From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arborium: init at 2.4.5
Date: Tue, 23 Dec 2025 10:43:34 +0000
Message-ID: <473536.rc2642750245@nixpkgs.nixlore.dev>
In-Reply-To: <473536.patch.933867c44dca@nixpkgs.nixlore.dev>
References: <473536@nixpkgs.nixlore.dev> <473536.patch.933867c44dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473536#discussion_r2642750245
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arborium/package.nix b/pkgs/by-name/ar/arborium/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchCrate,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

I think `finalAttrs` seems to be the preferred way now, see #315337 :)
