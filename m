From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlit-tui: 1.4.0 -> 1.5.2
Date: Wed, 05 Aug 2026 22:40:14 +0000
Message-ID: <549693.rc3724569916@nixpkgs.nixlore.dev>
In-Reply-To: <549693.patch.5a858cdf8dc0@nixpkgs.nixlore.dev>
References: <549693@nixpkgs.nixlore.dev> <549693.patch.5a858cdf8dc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549693#discussion_r3724569916
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlit-tui/package.nix b/pkgs/by-name/sq/sqlit-tui/package.nix
> @@ -27,28 +29,32 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>      sshtunnel
>      textual
>      textual-fastdatatable
>    ];
>  
>    pythonRelaxDeps = [
> -    "paramiko"
> +    # "paramiko"

remove ?
