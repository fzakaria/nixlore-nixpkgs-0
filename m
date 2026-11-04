From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cgt-calc: 2.0.0 -> 3.0.0
Date: Wed, 04 Nov 2026 11:45:09 +0000
Message-ID: <582379.rc4467010488@nixpkgs.nixlore.dev>
In-Reply-To: <582379.rc4466479824@nixpkgs.nixlore.dev>
References: <582379@nixpkgs.nixlore.dev> <582379.rc4466479824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582379#discussion_r4467010488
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

Done
