From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.pymorphy3: 2.0.4 -> 2.0.6
Date: Sat, 22 Nov 2025 16:29:00 +0000
Message-ID: <454488.rc2553228243@nixpkgs.nixlore.dev>
In-Reply-To: <454488.patch.69f35351053c@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev> <454488.patch.69f35351053c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488#discussion_r2553228243
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymorphy3/default.nix b/pkgs/development/python-modules/pymorphy3/default.nix
> @@ -2,44 +2,54 @@
> [...]
> +
> +  dependencies = [
> +    dawg2-python
>      pymorphy3-dicts-ru
>      pymorphy3-dicts-uk
>    ];
>  
> -  optional-dependencies.CLI = [ click ];

Why was this removed?
https://github.com/no-plagiarism/pymorphy3/blob/2.0.6/setup.py#L18
