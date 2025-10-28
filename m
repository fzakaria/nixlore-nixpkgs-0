From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Tue, 28 Oct 2025 03:02:33 +0000
Message-ID: <456329.rc2467745958@nixpkgs.nixlore.dev>
In-Reply-To: <456329.patch.05f443368ffe@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.patch.05f443368ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2467745958
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pycryptodome
> +    six
> +  ];
> +
> +  pythonImportsCheck = [ "baidubce" ];
> +
> +  meta = {
> +    description = "BCE SDK for python";

That's not descriptive.
