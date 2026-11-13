From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] atopile: 0.12.5 -> 0.15.9
Date: Fri, 13 Nov 2026 00:12:21 +0000
Message-ID: <532805.rc4558084668@nixpkgs.nixlore.dev>
In-Reply-To: <532805.patch.e1d50d38a853@nixpkgs.nixlore.dev>
References: <532805@nixpkgs.nixlore.dev> <532805.patch.e1d50d38a853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532805#discussion_r4558084668
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile-kicad-python/default.nix b/pkgs/development/python-modules/atopile-kicad-python/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "KiCad API Python Bindings (atopile fork)";
> +    homepage = "https://github.com/atopile/kicad-python";
> +    downloadPage = "https://github.com/atopile/kicad-python";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

Ass yourself as a maintainer
