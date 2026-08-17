From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kanjize: init at 1.6.1
Date: Mon, 17 Aug 2026 10:43:29 +0000
Message-ID: <543902.rc3795673413@nixpkgs.nixlore.dev>
In-Reply-To: <543902.patch.4e08969fe536@nixpkgs.nixlore.dev>
References: <543902@nixpkgs.nixlore.dev> <543902.patch.4e08969fe536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543902#discussion_r3795673413
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kanjize/default.nix b/pkgs/development/python-modules/kanjize/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  build-system = [
> +    setuptools
> +    hatchling
> +  ];
> +
> +  meta = {
> +    description = "Easy converter between Kanji-Number and Integer";
> +    homepage = "https://pypi.org/project/kanjize/";

Changelog is also available:

```suggestion
    homepage = "https://pypi.org/project/kanjize/";
    changelog = "https://github.com/nagataaaas/Kanjize/blob/${finalAttrs.src.rev}/CHANGELOG.md";
```
