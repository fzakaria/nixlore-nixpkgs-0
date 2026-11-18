From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openttd: update, openttd-opengfx: init at 8.0, openttd-catcodec: init at 1.1, openttd-opensfx: init at 1.0.3, openttd-openmsx: init at 0.4.2
Date: Wed, 18 Nov 2026 01:21:39 +0000
Message-ID: <589395.rc4608038662@nixpkgs.nixlore.dev>
In-Reply-To: <589395.patch.467a3c06a21a@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev> <589395.patch.467a3c06a21a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395#discussion_r4608038662
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openttd-opensfx/package.nix b/pkgs/by-name/op/openttd-opensfx/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/OpenTTD/OpenSFX/blob/master/changelog.txt";
> +    homepage = "https://github.com/OpenTTD/OpenSFX/";
> +    description = "Sound Base Set for OpenTTD";
> +    license = lib.licenses.cc-by-sa-30;
> +    maintainers = [ lib.maintainers.magicquark ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.all;
```
