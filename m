From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blint: 3.0.5 -> 4.0.1; python3Packages.{multi-demangle, wasm-tools}: init
Date: Sun, 08 Nov 2026 13:48:30 +0000
Message-ID: <584909.rc4506437897@nixpkgs.nixlore.dev>
In-Reply-To: <584909.patch.d458178977aa@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev> <584909.patch.d458178977aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909#discussion_r4506437897
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multi-demangle/default.nix b/pkgs/development/python-modules/multi-demangle/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "multi-demangle";
> +  version = "2.1.1";
> +  pyproject = true;
> +  __structuredAttrs = true;

nit: __structuredAttrs is set by default now in `buildPython*`
