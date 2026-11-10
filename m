From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.4.0
Date: Tue, 10 Nov 2026 01:27:32 +0000
Message-ID: <526979.rc4520059050@nixpkgs.nixlore.dev>
In-Reply-To: <526979.patch.078ee4f94068@nixpkgs.nixlore.dev>
References: <526979@nixpkgs.nixlore.dev> <526979.patch.078ee4f94068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526979#discussion_r4520059050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minilzo/default.nix b/pkgs/development/python-modules/minilzo/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-TNzA3D6FWKKdim/tXGahrjyAFOEtCidVSJDEJI92sUE=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  meta = {
> +    description = "Library to deal with lzo files compressed with lzop";

```suggestion
    description = "Library to deal with lzo files compressed with lzop";
    homepage = "https://github.com/Myldero/python-minilzo";
```
