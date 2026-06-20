From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hankel: fix changelog
Date: Sat, 20 Jun 2026 09:12:36 +0000
Message-ID: <515571.rc3445743785@nixpkgs.nixlore.dev>
In-Reply-To: <515571.patch.1753398017f0@nixpkgs.nixlore.dev>
References: <515571@nixpkgs.nixlore.dev> <515571.patch.1753398017f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515571#discussion_r3445743785
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hankel/default.nix b/pkgs/development/python-modules/hankel/default.nix
> @@ -55,7 +55,7 @@ buildPythonPackage (finalAttrs: {
>    meta = {
>      description = "Implementation of Ogata's (2005) method for Hankel transforms";
>      homepage = "https://github.com/steven-murray/hankel";
> -    changelog = "https://github.com/steven-murray/hankel/v${finalAttrs.version}/CHANGELOG.rst";
> +    changelog = "https://github.com/steven-murray/hankel/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/steven-murray/hankel/releases/tag/${finalAttrs.src.tag}";
```

In case that's still preferred?
