From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hstspreload: 2025.1.1 -> 2025.12.3
Date: Fri, 05 Dec 2025 22:04:37 +0000
Message-ID: <468170.rc2594100554@nixpkgs.nixlore.dev>
In-Reply-To: <468170.patch.133505370fb7@nixpkgs.nixlore.dev>
References: <468170@nixpkgs.nixlore.dev> <468170.patch.133505370fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468170#discussion_r2594100554
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hstspreload/default.nix b/pkgs/development/python-modules/hstspreload/default.nix
> @@ -8,7 +8,7 @@
>  
>  buildPythonPackage rec {
>    pname = "hstspreload";
> -  version = "2025.1.1";
> +  version = "2025.12.3";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.9";
```
