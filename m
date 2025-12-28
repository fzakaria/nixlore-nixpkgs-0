From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 28 Dec 2025 17:30:14 +0000
Message-ID: <453557.rc2649828600@nixpkgs.nixlore.dev>
In-Reply-To: <453557.patch.9a2f22270ca6@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.patch.9a2f22270ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r2649828600
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libeconf/package.nix b/pkgs/by-name/li/libeconf/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "openSUSE";
> +    repo = "libeconf";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-xvnyFdsv9sSXeSaKLHkk7DXZAf6XwY6KJfFSSNgnWOI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake

Having `cmake` first builds it using CMake rather than Meson, and then `meson` is redundant. Though, generally, we prefer Meson.


```suggestion
```
