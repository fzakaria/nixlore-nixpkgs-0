From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland2: init at 1.0.1
Date: Tue, 10 Mar 2026 00:29:15 +0000
Message-ID: <497342.rc2908634503@nixpkgs.nixlore.dev>
In-Reply-To: <497342.patch.ff9568073070@nixpkgs.nixlore.dev>
References: <497342@nixpkgs.nixlore.dev> <497342.patch.ff9568073070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497342#discussion_r2908634503
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eg/egl-wayland2/package.nix b/pkgs/by-name/eg/egl-wayland2/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  postInstall = ''
> +    substituteInPlace $out/share/egl/egl_external_platform.d/09_nvidia_wayland2.json \
> +      --replace-fail "libnvidia-egl-wayland2.so.1" "$out/lib/libnvidia-egl-wayland2.so.1"
> +  '';
> +
> +  meta = {
> +    description = "dma-buf-based Wayland external platform";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes:
> `meta.description` must be capitalized

```suggestion
    description = "Dma-buf-based Wayland external platform library";
```
