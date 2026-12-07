From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Mon, 07 Dec 2026 00:11:00 +0000
Message-ID: <582741.rc4819617069@nixpkgs.nixlore.dev>
In-Reply-To: <582741.rc4819207950@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev> <582741.rc4819207950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#discussion_r4819617069
X-GitHub-Login: pbsds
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

yeah, that gave me pause as well
