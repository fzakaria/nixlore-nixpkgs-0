From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ekphos: init at 0.20.10
Date: Thu, 21 May 2026 03:14:09 +0000
Message-ID: <480670.rc3278423725@nixpkgs.nixlore.dev>
In-Reply-To: <480670.patch.e5465fad58e1@nixpkgs.nixlore.dev>
References: <480670@nixpkgs.nixlore.dev> <480670.patch.e5465fad58e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480670#discussion_r3278423725
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ek/ekphos/package.nix b/pkgs/by-name/ek/ekphos/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ekphos";
> +  version = "0.15.0";

New version is up if you would like to bump
https://github.com/hanebox/ekphos/releases/tag/v0.20.10
