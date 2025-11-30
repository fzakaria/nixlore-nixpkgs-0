From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gbinder-python: 1.1.2 -> 1.3.0, waydroid: 1.5.4 -> 1.6.0, nixos/waydroid: fix systemd service
Date: Sun, 30 Nov 2025 09:05:24 +0000
Message-ID: <466506.rc2573525812@nixpkgs.nixlore.dev>
In-Reply-To: <466506.patch.593bd0d9bbee@nixpkgs.nixlore.dev>
References: <466506@nixpkgs.nixlore.dev> <466506.patch.593bd0d9bbee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466506#discussion_r2573525812
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gbinder-python/default.nix b/pkgs/development/python-modules/gbinder-python/default.nix
> @@ -34,13 +34,12 @@ buildPythonPackage rec {
> [...]
> +      --replace-fail "pkg-config" "$PKG_CONFIG"
>    '';
>  
>    meta = {
>      description = "Python bindings for libgbinder";
> -    homepage = "https://github.com/erfanoabdi/gbinder-python";
> +    homepage = "https://github.com/waydroid/gbinder-python";
>      license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```

https://github.com/waydroid/gbinder-python/blob/main/debian/copyright#L8
