From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcv: init at v0.3.1
Date: Sun, 01 Feb 2026 19:37:55 +0000
Message-ID: <483145.rc2751856440@nixpkgs.nixlore.dev>
In-Reply-To: <483145.patch.0706b85cf06c@nixpkgs.nixlore.dev>
References: <483145@nixpkgs.nixlore.dev> <483145.patch.0706b85cf06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483145#discussion_r2751856440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcv/package.nix b/pkgs/by-name/dc/dcv/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "dcv";
> +  version = "v0.3.1";

The v prefix should be dropped from version
