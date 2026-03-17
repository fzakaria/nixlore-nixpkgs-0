From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-ly: add yiyu as maintainer, cleanup
Date: Tue, 17 Mar 2026 20:19:58 +0000
Message-ID: <498736.rc2949356253@nixpkgs.nixlore.dev>
In-Reply-To: <498736.patch.90e4e9a25bea@nixpkgs.nixlore.dev>
References: <498736@nixpkgs.nixlore.dev> <498736.patch.90e4e9a25bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498736#discussion_r2949356253
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ly/default.nix b/pkgs/development/python-modules/python-ly/default.nix
> @@ -1,10 +1,11 @@
> [...]
>    hatchling,
> +  lib,
>    lxml,
>    pytestCheckHook,
> +  versionCheckHook,
>  }:
>  
>  buildPythonPackage rec {

```suggestion
buildPythonPackage ( finalAttrs: {
```
