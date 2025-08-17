From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprmagnifier: init at unstable-2025-05-16
Date: Sun, 17 Aug 2025 21:43:27 +0000
Message-ID: <434540.rc2281031237@nixpkgs.nixlore.dev>
In-Reply-To: <434540.patch.9d8255d7fe7f@nixpkgs.nixlore.dev>
References: <434540@nixpkgs.nixlore.dev> <434540.patch.9d8255d7fe7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434540#discussion_r2281031237
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprmagnifier/package.nix b/pkgs/by-name/hy/hyprmagnifier/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  hyprutils,
> +  hyprwayland-scanner,
> +  wayland-scanner,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "hyprmagnifier";
> +  version = "unstable-2025-05-16";

```suggestion
  version = "0.0.1-unstable-2025-05-16";
```

https://github.com/st0rmbtw/hyprmagnifier/blob/main/VERSION
