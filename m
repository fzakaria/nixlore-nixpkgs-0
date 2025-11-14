From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Fri, 14 Nov 2025 11:03:28 +0000
Message-ID: <454660.rc2527093970@nixpkgs.nixlore.dev>
In-Reply-To: <454660.patch.7b85e46e822b@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev> <454660.patch.7b85e46e822b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2527093970
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
> @@ -43,36 +35,28 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    pytestCheckHook
>    ];
>  
>    pythonImportsCheck = [
>      "chipsec"
>    ];
>  
> +  patches = [

This is usually defined at the top, near `src`.
