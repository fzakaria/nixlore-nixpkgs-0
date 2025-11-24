From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Mon, 24 Nov 2025 00:20:29 +0000
Message-ID: <456329.rc2554437106@nixpkgs.nixlore.dev>
In-Reply-To: <456329.rc2554211407@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.rc2554211407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2554437106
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

Browsing through the upstream repo, I only see Python code. So I guess it's `fromSource`. I'd still add it so people don't get confused about the wheel. Maybe also add a comment above `fetchPyPI` stating that no sdist is available
