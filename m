From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openttd: update, openttd-opengfx: init at 8.0, openttd-catcodec: init at 1.1, openttd-opensfx: init at 1.0.3, openttd-openmsx: init at 0.4.2
Date: Wed, 18 Nov 2026 01:21:08 +0000
Message-ID: <589395.rc4608035032@nixpkgs.nixlore.dev>
In-Reply-To: <589395.patch.1c367ef65f19@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev> <589395.patch.1c367ef65f19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395#discussion_r4608035032
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openttd-catcodec/package.nix b/pkgs/by-name/op/openttd-catcodec/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/OpenTTD/catcodec/blob/master/changelog.md";
> +    homepage = "https://github.com/OpenTTD/catcodec";
> +    description = "Encoder/decoder for OpenTTD Sound Base Sets";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = [ lib.maintainers.magicquark ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.all;
```
