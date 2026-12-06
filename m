From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Sun, 06 Dec 2026 22:32:55 +0000
Message-ID: <582741.rc4819207950@nixpkgs.nixlore.dev>
In-Reply-To: <582741.patch.c904a114cd94@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev> <582741.patch.c904a114cd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#discussion_r4819207950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
> @@ -1,52 +1,51 @@
> [...]
> -    tailer
> +    tabulate
>    ];
>  
> -  pythonRelaxDeps = [
> -    "dill"
> +  nativeBuildInputs = [
> +    python3.pkgs.wheelUnpackHook

I am surprised that this is not done automatically
