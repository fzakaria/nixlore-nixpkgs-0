From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybugdb, python3Packages.real-ladybug: init at 0.14.1
Date: Wed, 28 Jan 2026 15:46:41 +0000
Message-ID: <484447.rc2737281656@nixpkgs.nixlore.dev>
In-Reply-To: <484447.patch.b8ace9a5e365@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev> <484447.patch.b8ace9a5e365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447#discussion_r2737281656
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/real-ladybug/default.nix b/pkgs/development/python-modules/real-ladybug/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +
> +  pythonImportsCheck = [ "real_ladybug" ];
> +
> +  meta = {
> +    description = "Python bindings for LadybugDB, an embeddable property graph database management system (fork of Kuzu)";
> +    homepage = "https://ladybugdb.com/";

```suggestion
    homepage = "https://ladybugdb.com/";
    changelog = "https://github.com/LadybugDB/ladybug/releases/tag/${finalAttrs.src.tag}"
```
when `src.tag` is defined.
