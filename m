From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 23:23:46 +0000
Message-ID: <470777.rc2621169610@nixpkgs.nixlore.dev>
In-Reply-To: <470777.rc2620863789@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.rc2620863789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2621169610
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polling/default.nix b/pkgs/development/python-modules/polling/default.nix
> @@ -1,37 +1,36 @@
> [...]
> +    pytest
>    ];
>  
> +  pythonImportsCheck = [ "polling" ];
> +
>    meta = {
>      description = "Powerful polling utility in Python";
>      homepage = "https://github.com/justiniso/polling";

I think we should drop this package since it's old and been pulled
