From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whichllm: init at 0.5.7
Date: Thu, 04 Jun 2026 00:10:14 +0000
Message-ID: <522384.rc3352649115@nixpkgs.nixlore.dev>
In-Reply-To: <522384.rc3352155180@nixpkgs.nixlore.dev>
References: <522384@nixpkgs.nixlore.dev> <522384.rc3352155180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522384#discussion_r3352649115
X-GitHub-Login: jaredmontoya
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

I was using the unstable branch since my first day on NixOS until now but recently I decided to give stable a try so this is my first time backporting. Can you please tell me how a typical workflow looks like in this situation?

Does this mean that I need to create a new PR to master with your requested changes and then add back port labels to it too?

This package does not exist in 26.05, does this mean that the automatic backport of my new pr with your requested changes has to be merged right after this old PR's backports are merged?

Is this supposed to be a manual backport now instead?

If the automatic backport PR's for this PR are not needed does one just close them and remove the backport label?
