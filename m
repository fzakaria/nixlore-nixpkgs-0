From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mklittlefs: init at 4.1.0
Date: Fri, 28 Nov 2025 09:07:35 +0000
Message-ID: <450086.rc2570910267@nixpkgs.nixlore.dev>
In-Reply-To: <450086.rc2569839890@nixpkgs.nixlore.dev>
References: <450086@nixpkgs.nixlore.dev> <450086.rc2569839890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450086#discussion_r2570910267
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mklittlefs/package.nix b/pkgs/by-name/mk/mklittlefs/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "CPPFLAGS=-DLFS_NAME_MAX=255"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    ./run_tests.sh tests || true

> Wait so we allow these tests to fail?

Hi,

No, it was for my initial debug build.

Best Regards
