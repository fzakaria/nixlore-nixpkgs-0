From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-monty: init at 0.0.13
Date: Fri, 17 Apr 2026 22:02:34 +0000
Message-ID: <510927.rc3103530690@nixpkgs.nixlore.dev>
In-Reply-To: <510927.rc3103276180@nixpkgs.nixlore.dev>
References: <510927@nixpkgs.nixlore.dev> <510927.rc3103276180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510927#discussion_r3103530690
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-monty/default.nix b/pkgs/development/python-modules/pydantic-monty/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    pytest-pretty
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "pydantic_monty" ];
> +
> +  meta = {
> +    description = "A minimal, secure Python interpreter written in Rust for use by AI";

Ugh I remember seeing this tree-wide adjustment, I wasn't sure if that also held also for descriptions taken verbatim from upstream documentation or _just_ for descriptions written by nix maintainers
