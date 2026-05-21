From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elegant-grub2-themes: init at 0-unstable-2025-09-13
Date: Thu, 21 May 2026 02:07:53 +0000
Message-ID: <469429.rc3278216118@nixpkgs.nixlore.dev>
In-Reply-To: <469429.patch.1eabbd6aa42e@nixpkgs.nixlore.dev>
References: <469429@nixpkgs.nixlore.dev> <469429.patch.1eabbd6aa42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469429#discussion_r3278216118
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elegant-grub2-themes/package.nix b/pkgs/by-name/el/elegant-grub2-themes/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    meta = with lib; {
> +      description = "Elegant grub2 themes for all linux systems";
> +      homepage = "https://github.com/vinceliuice/Elegant-grub2-themes";
> +      license = licenses.gpl3Only;
> +      maintainers = [ ];
> +      platforms = lib.platforms.linux;
> +    };

> [meta.maintainers must be set for new packages.](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)

```suggestion
    meta = {
      description = "Elegant grub2 themes for all linux systems";
      homepage = "https://github.com/vinceliuice/Elegant-grub2-themes";
      license = lib.licenses.gpl3Only;
      maintainers = [ ]; # add yourself as a maintainer
      platforms = lib.platforms.linux;
    };
```
