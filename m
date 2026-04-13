From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itgmania: add new package scope for themes, update to 1.2.1
Date: Mon, 13 Apr 2026 13:28:58 +0000
Message-ID: <501591.rc3073300334@nixpkgs.nixlore.dev>
In-Reply-To: <501591.patch.0179c4859ca0@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev> <501591.patch.0179c4859ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591#discussion_r3073300334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix b/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "Simply-Love-SM5";
> +    tag = finalAttrs.version;
> +    hash = "sha256-4EkCR9M8xip2b8ddWyUIom2HM72Ba8KdVodIyc5h4p8=";
> +  };
> +
> +  postInstall = ''
> +    mkdir -p "$out/itgmania/Themes/${finalAttrs.pname}"
> +    mv * "$out/itgmania/Themes/${finalAttrs.pname}"

```suggestion
    mkdir -p "$out/itgmania/Themes/zmod-simply-love"
    mv * "$out/itgmania/Themes/zmod-simply-love"
```
thats an anti pattern
