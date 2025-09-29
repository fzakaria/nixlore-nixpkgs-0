From: "gwg313" <gwg313@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yatto: init at 0.18.1
Date: Mon, 29 Sep 2025 02:03:59 +0000
Message-ID: <447026.rc2386520016@nixpkgs.nixlore.dev>
In-Reply-To: <447026.rc2386510393@nixpkgs.nixlore.dev>
References: <447026@nixpkgs.nixlore.dev> <447026.rc2386510393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447026#discussion_r2386520016
X-GitHub-Login: gwg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yatto/package.nix b/pkgs/by-name/ya/yatto/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGoModule,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "yatto";
> +  version = "0.8.1";

yes
