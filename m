From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidcraft: init at 0.51.2
Date: Sun, 22 Nov 2026 13:15:03 +0000
Message-ID: <573809.rc4658250827@nixpkgs.nixlore.dev>
In-Reply-To: <573809.patch.ac4c597e2812@nixpkgs.nixlore.dev>
References: <573809@nixpkgs.nixlore.dev> <573809.patch.ac4c597e2812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573809#discussion_r4658250827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  cargoInstallFlags = [
> +    "-p"
> +    "solidcraft"
> +    "-p"
> +    "solidcraft-cli"
> +  ];
> +  # `cargo xtask ci` is the test gate (it wants a wasm target and a GPU); the sandbox has
> +  # neither.

```suggestion
  # running tests requires a GPU
```
we have wasm in rust
