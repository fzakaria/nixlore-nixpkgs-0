From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geobug: init at 0.9.1
Date: Sat, 30 May 2026 17:43:58 +0000
Message-ID: <526001.rc3329085946@nixpkgs.nixlore.dev>
In-Reply-To: <526001.patch.87784a4f09d3@nixpkgs.nixlore.dev>
References: <526001@nixpkgs.nixlore.dev> <526001.patch.87784a4f09d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526001#discussion_r3329085946
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geobug/package.nix b/pkgs/by-name/ge/geobug/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Adaptive GeoClue client";
> +    homepage = "https://codeberg.org/tpikonen/geobug";

```suggestion
    homepage = "https://codeberg.org/tpikonen/geobug";
    changelog = "https://codeberg.org/tpikonen/geobug/releases/tag/${finalAttrs.version}";
```
