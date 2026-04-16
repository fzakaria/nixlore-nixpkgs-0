From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prefab-ui: init at 0.19.1
Date: Thu, 16 Apr 2026 11:05:12 +0000
Message-ID: <510123.rc3092706247@nixpkgs.nixlore.dev>
In-Reply-To: <510123.rc3088423788@nixpkgs.nixlore.dev>
References: <510123@nixpkgs.nixlore.dev> <510123.rc3088423788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510123#discussion_r3092706247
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

>If so, maybe we should patch its path in the code instead.

Do you mean patch the path to directly reference the deno bin in the Nix store by substituting in a string with something like `${lib.getExe deno}` or something like that? that sounds good to me 👍
