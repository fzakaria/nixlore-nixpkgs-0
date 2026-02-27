From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] supabase-py: 2.27.2 -> 2.28.0
Date: Fri, 27 Feb 2026 03:34:46 +0000
Message-ID: <494511.rc2862328297@nixpkgs.nixlore.dev>
In-Reply-To: <494511.patch.9e740a0a4f3c@nixpkgs.nixlore.dev>
References: <494511@nixpkgs.nixlore.dev> <494511.patch.9e740a0a4f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494511#discussion_r2862328297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/realtime/default.nix b/pkgs/development/python-modules/realtime/default.nix
> @@ -1,58 +1,64 @@
> [...]
> +  nativeBuildInputs = [ pythonRelaxDepsHook ];
> +  pythonRelaxDeps = [ "websockets" ];
>  
>    nativeCheckInputs = [
>      aiohttp
> -    pytest-asyncio
>      pytestCheckHook
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
