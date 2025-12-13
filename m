From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-ota-payload-extractor: init at 1.1
Date: Sat, 13 Dec 2025 19:45:20 +0000
Message-ID: <469601.rc2616493168@nixpkgs.nixlore.dev>
In-Reply-To: <469601.patch.6122c213bd11@nixpkgs.nixlore.dev>
References: <469601@nixpkgs.nixlore.dev> <469601.patch.6122c213bd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469601#discussion_r2616493168
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-ota-payload-extractor/package.nix b/pkgs/by-name/an/android-ota-payload-extractor/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finallAttrs :{

Nice, but needs nixfmt and spellcheck desperately :rofl:
