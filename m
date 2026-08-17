From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Mon, 17 Aug 2026 18:37:13 +0000
Message-ID: <553381.rc3797882240@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3797882240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/kirodotdev/KiroCrew/releases/download/v${finalAttrs.version}/kirocrew-${finalAttrs.version}-py3-none-any.whl";
> +    hash = "sha256-MptLLicdElPrmyEV8ZlQSFGBk08rp97RqZPt+/SMb5A=";
> +  };
> +
> +  format = "wheel";
> +
> +  # Dependencies for the wheel

```suggestion
```
