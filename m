From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] supabase-py: 2.27.2 -> 2.28.0
Date: Fri, 27 Feb 2026 03:34:56 +0000
Message-ID: <494511.rc2862328693@nixpkgs.nixlore.dev>
In-Reply-To: <494511.patch.fedce9412167@nixpkgs.nixlore.dev>
References: <494511@nixpkgs.nixlore.dev> <494511.patch.fedce9412167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494511#discussion_r2862328693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/postgrest/default.nix b/pkgs/development/python-modules/postgrest/default.nix
> @@ -1,61 +1,71 @@
> [...]
> +      --replace-warn 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'
> +  '';
> 
>    nativeCheckInputs = [
>      pytestCheckHook
> -    h2
> +    pytest-asyncio
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
