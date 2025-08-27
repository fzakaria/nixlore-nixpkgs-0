From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbcat: init at 1.0.0
Date: Wed, 27 Aug 2025 00:55:25 +0000
Message-ID: <437099.rc2302518283@nixpkgs.nixlore.dev>
In-Reply-To: <437099.patch.07bb2186dfe5@nixpkgs.nixlore.dev>
References: <437099@nixpkgs.nixlore.dev> <437099.patch.07bb2186dfe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437099#discussion_r2302518283
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbcat/package.nix b/pkgs/by-name/nb/nbcat/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "akopdev";
> +    repo = "nbcat";
> +    rev = "v${version}";
> +    sha256 = "sha256-DD5/KPKdz1VgPWZqjal98UrbACoVvEls/LnMY1AYRdw=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "akopdev";
    repo = "nbcat";
    tag = "v${version}";
    hash = "sha256-DD5/KPKdz1VgPWZqjal98UrbACoVvEls/LnMY1AYRdw=";
  };
```
