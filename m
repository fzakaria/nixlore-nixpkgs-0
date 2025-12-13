From: "Redlonghead" <Redlonghead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urdf-viz: init at 0.46.1
Date: Sat, 13 Dec 2025 06:42:10 +0000
Message-ID: <470290.rc2616131865@nixpkgs.nixlore.dev>
In-Reply-To: <470290.patch.661472f81c45@nixpkgs.nixlore.dev>
References: <470290@nixpkgs.nixlore.dev> <470290.patch.661472f81c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470290#discussion_r2616131865
X-GitHub-Login: Redlonghead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urdf-viz/package.nix b/pkgs/by-name/ur/urdf-viz/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      lockFileContents = fixupLockFile ./Cargo.lock;
> +    };
> +
> +  # Add all buildtime dependencies
> +  nativeBuildInputs = [
> +    pkgs.cargo
> +    pkgs.rustc
> +    pkgs.autoPatchelfHook

```suggestion
    autoPatchelfHook
```

cargo and rustc are already in the shell
