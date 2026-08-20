From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pcffont: 0.0.25 -> 0.0.33
Date: Thu, 20 Aug 2026 21:03:04 +0000
Message-ID: <553882.rc3825328288@nixpkgs.nixlore.dev>
In-Reply-To: <553882.patch.49f3caaecd68@nixpkgs.nixlore.dev>
References: <553882@nixpkgs.nixlore.dev> <553882.patch.49f3caaecd68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553882#discussion_r3825328288
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pcffont/default.nix b/pkgs/development/python-modules/pcffont/default.nix
> @@ -6,25 +6,28 @@
> [...]
>    };
>  
>    build-system = [ uv-build ];
>  
> -  dependencies = [ bdffont ];
> -
>    nativeCheckInputs = [ pytestCheckHook ];
> +  checkInputs = [

Use `nativeCheckInputs`.
