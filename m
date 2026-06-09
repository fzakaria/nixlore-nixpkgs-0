From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.4.0
Date: Tue, 09 Jun 2026 20:59:54 +0000
Message-ID: <526979.rc3383814208@nixpkgs.nixlore.dev>
In-Reply-To: <526979.patch.078ee4f94068@nixpkgs.nixlore.dev>
References: <526979@nixpkgs.nixlore.dev> <526979.patch.078ee4f94068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526979#discussion_r3383814208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minilzo/default.nix b/pkgs/development/python-modules/minilzo/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "1.2";
> +  format = "setuptools";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-TNzA3D6FWKKdim/tXGahrjyAFOEtCidVSJDEJI92sUE=";
> +  };
> +  build-system = [ setuptools ];
> +  meta = {

```suggestion
  version = "1.2";

  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-TNzA3D6FWKKdim/tXGahrjyAFOEtCidVSJDEJI92sUE=";
  };

  build-system = [ setuptools ];

  meta = {
```
