From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.linkify-it-py: 2.0.3 -> 2.2.0
Date: Mon, 23 Nov 2026 05:35:52 +0000
Message-ID: <591951.rc4662156633@nixpkgs.nixlore.dev>
In-Reply-To: <591951.patch.8d87693c7477@nixpkgs.nixlore.dev>
References: <591951@nixpkgs.nixlore.dev> <591951.patch.8d87693c7477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591951#discussion_r4662156633
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linkify-it-py/default.nix b/pkgs/development/python-modules/linkify-it-py/default.nix
> @@ -3,34 +3,35 @@
> [...]
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-timeout
> +  ];
>  
>    meta = {
>      description = "Links recognition library with full unicode support";

```suggestion
  meta = {
    changelog = "https://github.com/tsutsu3/linkify-it-py/blob/${finalAttrs.src.tag}/CHANGELOG.md";
    description = "Links recognition library with full unicode support";
```
