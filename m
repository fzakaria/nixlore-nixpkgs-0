From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motioneye: init at 0.43.1
Date: Sun, 22 Mar 2026 22:42:52 +0000
Message-ID: <502230.rc2972211512@nixpkgs.nixlore.dev>
In-Reply-To: <502230.patch.faa5144a470d@nixpkgs.nixlore.dev>
References: <502230@nixpkgs.nixlore.dev> <502230.patch.faa5144a470d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502230#discussion_r2972211512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motioneye/package.nix b/pkgs/by-name/mo/motioneye/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-ckOgYmOP5irjNutcC3FMZPBexn/CldG0UtFZ+tPYNJ4=";
> +  };
> +
> +  build-system = with pp; [
> +    setuptools
> +  ];
> +
> +  dependencies = with pp; [

```suggestion
  build-system = with python3Packages; [
    setuptools
  ];

  dependencies = with python3Packages; [
```
