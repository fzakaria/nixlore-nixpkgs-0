From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: default to 64KB page size on ppc64 and add overridable `pageSizeKiB`
Date: Tue, 10 Mar 2026 06:18:37 +0000
Message-ID: <498442.rc2909587141@nixpkgs.nixlore.dev>
In-Reply-To: <498442.patch.e29eca25fc5c@nixpkgs.nixlore.dev>
References: <498442@nixpkgs.nixlore.dev> <498442.patch.e29eca25fc5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498442#discussion_r2909587141
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jemalloc/package.nix b/pkgs/by-name/je/jemalloc/package.nix
> @@ -54,12 +66,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      toString
> +        {
> +          "4" = 12;
> +          "16" = 14;
> +          "64" = 16;
> +        }
> +        ."${toString pageSizeKiB}"
> +

```suggestion
```
