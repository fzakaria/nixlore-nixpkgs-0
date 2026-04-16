From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prefab-ui: init at 0.19.1
Date: Thu, 16 Apr 2026 11:01:43 +0000
Message-ID: <510123.rc3092688188@nixpkgs.nixlore.dev>
In-Reply-To: <510123.rc3088423788@nixpkgs.nixlore.dev>
References: <510123@nixpkgs.nixlore.dev> <510123.rc3088423788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510123#discussion_r3092688188
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefab-ui/default.nix b/pkgs/development/python-modules/prefab-ui/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    cyclopts
> +    pydantic
> +    rich
> +  ];
> +
> +  propagatedBuildInputs = [
> +    deno
> +  ];

it is required at runtime in order to support their sandbox component:
https://github.com/PrefectHQ/prefab/blob/main/src/prefab_ui/sandbox/_pyodide.py#L56-L61
