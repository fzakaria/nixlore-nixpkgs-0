From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] treewide: fix licenses
Date: Mon, 28 Sep 2026 09:30:07 +0000
Message-ID: <567277.rc4120554432@nixpkgs.nixlore.dev>
In-Reply-To: <567277.patch.ac6c3ed1e8f8@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev> <567277.patch.ac6c3ed1e8f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277#discussion_r4120554432
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/of/offensive-azure/package.nix b/pkgs/by-name/of/offensive-azure/package.nix
> @@ -51,7 +51,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    meta = {
>      description = "Collection of offensive tools targeting Microsoft Azure";
>      homepage = "https://github.com/blacklanternsecurity/offensive-azure";
> -    license = lib.licenses.mit;
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
Should be GPL-3.0-or-later: the header in https://github.com/blacklanternsecurity/offensive-azure/blob/dev/offensive_azure/Azure_AD/get_subscriptions.py says `either version 3 of the License, or
(at your option) any later version`.
