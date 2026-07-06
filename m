From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sharedmem: migrate to pyproject
Date: Mon, 06 Jul 2026 15:02:57 +0000
Message-ID: <537709.rc3529893755@nixpkgs.nixlore.dev>
In-Reply-To: <537709.rc3525649745@nixpkgs.nixlore.dev>
References: <537709@nixpkgs.nixlore.dev> <537709.rc3525649745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537709#discussion_r3529893755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sharedmem/default.nix b/pkgs/development/python-modules/sharedmem/default.nix
> @@ -1,27 +1,35 @@
> [...]
> +
> +  pythonImportsCheck = [ "sharedmem" ];
>  
>    meta = {
>      homepage = "http://rainwoodman.github.io/sharedmem/";
>      description = "Easier parallel programming on shared memory computers";
>      maintainers = with lib.maintainers; [ edwtjo ];
>      license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
