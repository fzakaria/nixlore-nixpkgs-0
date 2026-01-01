From: "hhei48" <hhei48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instagram-cli: init at 1.4.0
Date: Thu, 01 Jan 2026 03:17:35 +0000
Message-ID: <475508.rc2656060687@nixpkgs.nixlore.dev>
In-Reply-To: <475508.rc2656018817@nixpkgs.nixlore.dev>
References: <475508@nixpkgs.nixlore.dev> <475508.rc2656018817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475508#discussion_r2656060687
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instagram-cli/package.nix b/pkgs/by-name/in/instagram-cli/package.nix
> @@ -0,0 +1,51 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  nodejs_24,
> +  buildNpmPackage,
> +}:
> +let
> +  ghTag = "ts-v1.4.0";

I want to keep everything that is changeable in one place so I put everything on top.
