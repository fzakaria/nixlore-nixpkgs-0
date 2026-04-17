From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-monty: init at 0.0.13
Date: Fri, 17 Apr 2026 22:01:23 +0000
Message-ID: <510927.rc3103526351@nixpkgs.nixlore.dev>
In-Reply-To: <510927.rc3103274426@nixpkgs.nixlore.dev>
References: <510927@nixpkgs.nixlore.dev> <510927.rc3103274426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510927#discussion_r3103526351
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-monty/default.nix b/pkgs/development/python-modules/pydantic-monty/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    "crates/monty-python/Cargo.toml"
> +  ];
> +
> +  pytestFlags = [
> +    "--config-file"
> +    "crates/monty-python/pyproject.toml"
> +  ];
> +

 The issue is that Maturín needs to build/import rust crates from parents of the monty-python for, not _just_ the stuff in monty-python
