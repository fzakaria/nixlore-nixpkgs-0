From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icon-library: 0.0.19 -> 0.0.22
Date: Sat, 05 Sep 2026 21:16:15 +0000
Message-ID: <500055.rc3942079492@nixpkgs.nixlore.dev>
In-Reply-To: <500055.patch.ed34526e265e@nixpkgs.nixlore.dev>
References: <500055@nixpkgs.nixlore.dev> <500055.patch.ed34526e265e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500055#discussion_r3942079492
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icon-library/package.nix b/pkgs/by-name/ic/icon-library/package.nix
> @@ -20,11 +21,16 @@
> [...]
> -    hash = "sha256-nWGTYoSa0/fxnD0Mb2132LkeB1oa/gj/oIXBbI+FDw8=";
> +    url = "https://gitlab.gnome.org/World/design/icon-library/-/releases/${finalAttrs.version}/downloads/icon-library-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-2Yh50TH+MHGpW1lZZXJ0FbP6VwPTmuesfhAZNSIt0bw=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-OkVUAQnui0PzYXjoC6nTcLNqD/TLkz5pVtjV+7KSUq4=";

Is this needed anymore?

```suggestion
```
