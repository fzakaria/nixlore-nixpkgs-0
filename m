From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: build and bundle lrclib-solver
Date: Wed, 22 Jul 2026 20:08:04 +0000
Message-ID: <521432.rc3633449059@nixpkgs.nixlore.dev>
In-Reply-To: <521432.patch.ce70ace726fe@nixpkgs.nixlore.dev>
References: <521432@nixpkgs.nixlore.dev> <521432.patch.ce70ace726fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521432#discussion_r3633449059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -24,20 +24,42 @@
> [...]
> +in
> +python3Packages.buildPythonApplication {
> +  pname = "tauon";
> +  pyproject = true;
> +  inherit version src;
> +
> +  passthru = { inherit lrclib-solver; };
> +

```suggestion
```
