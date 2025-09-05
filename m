From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Fri, 05 Sep 2025 01:16:15 +0000
Message-ID: <433247.rc2323877534@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.7525696a1193@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.7525696a1193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2323877534
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trianglesolver/default.nix b/pkgs/development/python-modules/trianglesolver/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "1.2";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-SvGKreV51cDWQ4mz5lrq8Gz/JjGXYszYWeMmhVmnauo=";
> +  };
> +
> +  pyproject = true;
> +  build-system = [ setuptools ];

just a nit in order and blank
```suggestion
  pname = "trianglesolver";
  version = "1.2";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-SvGKreV51cDWQ4mz5lrq8Gz/JjGXYszYWeMmhVmnauo=";
  };

  build-system = [ setuptools ];
```
