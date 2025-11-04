From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Tue, 04 Nov 2025 21:45:14 +0000
Message-ID: <457950.rc2492130588@nixpkgs.nixlore.dev>
In-Reply-To: <457950.patch.2ff05e71b2a3@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev> <457950.patch.2ff05e71b2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#discussion_r2492130588
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headson/package.nix b/pkgs/by-name/he/headson/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    #tag = "v${finalAttrs.version}";
> +    rev = "34dfc6c27a6ca17dfdf5ab69d663500c9398a123";
> +    hash = "sha256-OgGoRM28PPCf0QfeHoUJaaHRFFXHL8ey2Xvf+qCRs6o=";
> +    #hash =
> +    #  if stdenvNoCC.isDarwin then
> +    #    "sha256-PUCm+K4mQ7F/hkaSWbd/IYx9NG0it/VwIj4EVXeIVGU="
> +    #  else
> +    #    "sha256-m7GcCjxFjSEF/Y8o/789E4s+4QZhWUWI/lUvFz4xKQo=";

```suggestion
```
