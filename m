From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cgt-calc: 2.0.0 -> 3.0.0
Date: Sat, 07 Nov 2026 09:34:12 +0000
Message-ID: <582379.rc4501137071@nixpkgs.nixlore.dev>
In-Reply-To: <582379.rc4466479824@nixpkgs.nixlore.dev>
References: <582379@nixpkgs.nixlore.dev> <582379.rc4466479824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582379#discussion_r4501137071
X-GitHub-Login: dwoffinden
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

Lol: https://github.com/NixOS/nixpkgs/pull/584220
