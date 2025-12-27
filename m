From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add hoymiles-wifi & ha-hoymiles-wifi packages
Date: Sat, 27 Dec 2025 21:37:30 +0000
Message-ID: <474630.rc2649337850@nixpkgs.nixlore.dev>
In-Reply-To: <474630.patch.3722b9248112@nixpkgs.nixlore.dev>
References: <474630@nixpkgs.nixlore.dev> <474630.patch.3722b9248112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474630#discussion_r2649337850
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hoymiles-wifi/default.nix b/pkgs/development/python-modules/hoymiles-wifi/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  build-system = [ pkgs.python3Packages.setuptools ];
> +
> +  propagatedBuildInputs = [
> +    pkgs.python3Packages.protobuf
> +    pkgs.python3Packages.crcmod
> +    pkgs.python3Packages.cryptography
> +  ];

```suggestion
  build-system = [ setuptools ];

  dependencies = [
    crcmod
    cryptography
    protobuf
  ];
```
