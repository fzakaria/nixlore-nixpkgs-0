From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybase62: 0.5.0 -> 1.0.0
Date: Mon, 29 Jun 2026 02:17:03 +0000
Message-ID: <535952.rc3488991076@nixpkgs.nixlore.dev>
In-Reply-To: <535952.patch.dd8271827099@nixpkgs.nixlore.dev>
References: <535952@nixpkgs.nixlore.dev> <535952.patch.dd8271827099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535952#discussion_r3488991076
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybase62/default.nix b/pkgs/development/python-modules/pybase62/default.nix
> @@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
>    meta = {
>      description = "Module for base62 encoding";
>      homepage = "https://github.com/suminb/base62";
> -    changelog = "https://github.com/suminb/base62/releases/tag/${finalAttrs.src.tag}";
> +    changelog = "https://github.com/suminb/base62/releases/tag/v${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/suminb/base62/releases/tag/${finalAttrs.src.tag}";
```
