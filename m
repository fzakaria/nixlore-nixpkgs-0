From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdp8: init at 8.0.1
Date: Wed, 14 Jan 2026 07:14:15 +0000
Message-ID: <478994.rc2689236697@nixpkgs.nixlore.dev>
In-Reply-To: <478994.patch.c58872b0d35e@nixpkgs.nixlore.dev>
References: <478994@nixpkgs.nixlore.dev> <478994.patch.c58872b0d35e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478994#discussion_r2689236697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdp8/package.nix b/pkgs/by-name/cd/cdp8/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation (final: {
> +  pname = "CDP8";
> +  version = "8.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ComposersDesktop";
> +    repo = "CDP8";
> +    rev = "57067a05b0f925cceb3a6c3368afb4d85a7b2842"; # tagged commit doesn't build

Then we must adjust version to contain -unstable-2025-12-24 or what the correct date of the commit is.
