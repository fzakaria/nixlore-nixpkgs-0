From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Mon, 09 Nov 2026 17:09:54 +0000
Message-ID: <582741.rc4515603382@nixpkgs.nixlore.dev>
In-Reply-To: <582741.rc4501600509@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev> <582741.rc4501600509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#discussion_r4515603382
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
> @@ -29,25 +26,27 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
>  
> -  pythonRelaxDeps = [
> -    "dill"
> +  nativeBuildInputs = [
> +    python3.pkgs.wheelUnpackHook
>    ];
>  
> -  pythonImportsCheck = [ "localstack" ];

> `pythonImportsCheck = [ "localstack_cli" ];` maybe

Ah yes indeed.
