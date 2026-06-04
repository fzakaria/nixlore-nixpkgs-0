From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whichllm: init at 0.5.7
Date: Thu, 04 Jun 2026 00:17:09 +0000
Message-ID: <522384.rc3352668958@nixpkgs.nixlore.dev>
In-Reply-To: <522384.rc3352155180@nixpkgs.nixlore.dev>
References: <522384@nixpkgs.nixlore.dev> <522384.rc3352155180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522384#discussion_r3352668958
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      dbgpu
> +      httpx
> +      nvidia-ml-py
> +      psutil
> +      rich
> +      typer
> +    ]
> +    ++ python3Packages.dbgpu.optional-dependencies.fuzz;

> Does this mean that I need to create a new PR to master with your requested changes and then add back port labels to it too?

Yes.
