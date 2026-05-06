From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xacro: init at 2.1.1, xacrodoc: init at 2.0.1
Date: Wed, 06 May 2026 14:52:16 +0000
Message-ID: <517018.rc3196396530@nixpkgs.nixlore.dev>
In-Reply-To: <517018.patch.a5d2178c460e@nixpkgs.nixlore.dev>
References: <517018@nixpkgs.nixlore.dev> <517018.patch.a5d2178c460e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517018#discussion_r3196396530
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xacrodoc/package.nix b/pkgs/by-name/xa/xacrodoc/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      mujoco
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "xacrodoc"
> +  ];
> +

any way to get these tests running too? https://github.com/adamheins/xacrodoc/tree/main/tests
