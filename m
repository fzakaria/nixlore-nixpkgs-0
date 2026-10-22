From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grpc: 1.84.0 -> 1.84.1
Date: Thu, 22 Oct 2026 23:34:06 +0000
Message-ID: <577567.rc4354627866@nixpkgs.nixlore.dev>
In-Reply-To: <577567.patch.891e80f101ed@nixpkgs.nixlore.dev>
References: <577567@nixpkgs.nixlore.dev> <577567.patch.891e80f101ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577567#discussion_r4354627866
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpcio-testing/default.nix b/pkgs/development/python-modules/grpcio-testing/default.nix
> @@ -12,13 +12,13 @@
> [...]
> +  version = "1.84.1";
>    pyproject = true;
>  
>    src = fetchPypi {
>      pname = "grpcio_testing";
>      inherit version;
> -    hash = "sha256-QT0NHlyGab385gx380aoBryPcUtZfJC/IA9D3sYGJFg=";
> +    hase = "sha256-LwZS368ySLe3ETXtK1BaVNRjfQLnOrOtWxfy0YQjPtw=";

Typo
```suggestion
    hash = "sha256-LwZS368ySLe3ETXtK1BaVNRjfQLnOrOtWxfy0YQjPtw=";
```
