From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.17.0
Date: Fri, 20 Feb 2026 00:21:50 +0000
Message-ID: <469865.rc2830773350@nixpkgs.nixlore.dev>
In-Reply-To: <469865.patch.74ac585d336f@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev> <469865.patch.74ac585d336f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865#discussion_r2830773350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
> @@ -31,32 +32,28 @@
> [...]
> -buildPythonApplication rec {
> +buildPythonApplication (finalAttrs: {
>    pname = "devpi-server";
> -  version = "6.15.0";
> +  version = "6.17.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
```
We do not have such versions anymore
