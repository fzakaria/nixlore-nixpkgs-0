From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-olm: init at 1.0.0
Date: Wed, 30 Jul 2025 18:29:49 +0000
Message-ID: <429561.rc2243556972@nixpkgs.nixlore.dev>
In-Reply-To: <429561.rc2243516626@nixpkgs.nixlore.dev>
References: <429561@nixpkgs.nixlore.dev> <429561.rc2243516626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429561#discussion_r2243556972
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-olm/package.nix b/pkgs/by-name/fo/fosrl-olm/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +# versionCheckHook,
> +}:
> +
> +buildGoModule rec {
> +  pname = "olm";

okay, cool, then rename the pname to match `fosrl-olm` like the path
