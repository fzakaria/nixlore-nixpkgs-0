From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperglot: init at 0.7.3
Date: Sun, 21 Sep 2025 13:00:37 +0000
Message-ID: <444808.rc2366220568@nixpkgs.nixlore.dev>
In-Reply-To: <444808@nixpkgs.nixlore.dev>
References: <444808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444808#discussion_r2366220568
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperglot/package.nix b/pkgs/by-name/hy/hyperglot/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  build-system = [ python3Packages.setuptools ];
> +
> +  pythonImportsCheck = [ "hyperglot" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A database and tools for detecting language support in fonts";

```suggestion
    description = "Database and tools for detecting language support in fonts";
```
