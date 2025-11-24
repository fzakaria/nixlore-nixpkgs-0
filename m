From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Mon, 24 Nov 2025 00:16:41 +0000
Message-ID: <456329.rc2554434122@nixpkgs.nixlore.dev>
In-Reply-To: <456329.rc2554211407@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.rc2554211407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2554434122
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aistudio-sdk/default.nix b/pkgs/development/python-modules/aistudio-sdk/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    psutil
> +    requests
> +    tqdm
> +  ];
> +
> +  pythonImportsCheck = [ "aistudio_sdk" ];
> +
> +  meta = {

Mostly or exclusively? The only reason I brought it up is cause it's a wheel. But I see that's the only option on PyPI.
