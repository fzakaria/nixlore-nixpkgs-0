From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cgt-calc: 2.0.0 -> 3.0.0
Date: Wed, 04 Nov 2026 10:39:53 +0000
Message-ID: <582379.rc4466479824@nixpkgs.nixlore.dev>
In-Reply-To: <582379.patch.5759cf395ef5@nixpkgs.nixlore.dev>
References: <582379@nixpkgs.nixlore.dev> <582379.patch.5759cf395ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582379#discussion_r4466479824
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iso4217parse/default.nix b/pkgs/development/python-modules/iso4217parse/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pytest-cov-stub,
> +  pytestCheckHook,
> +  iso3166,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "iso4217parse";
> +  version = "0.6.2";

This would be `0.6.2-unstable-2026-09-08`, since you do not pull the tagged release.
