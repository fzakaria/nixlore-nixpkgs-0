From: "nooneknowspeter" <nooneknowspeter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] talculate: init at 0.2.0
Date: Sat, 26 Jul 2025 10:35:40 +0000
Message-ID: <428421.rc2232838899@nixpkgs.nixlore.dev>
In-Reply-To: <428421.rc2232588504@nixpkgs.nixlore.dev>
References: <428421@nixpkgs.nixlore.dev> <428421.rc2232588504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428421#discussion_r2232838899
X-GitHub-Login: nooneknowspeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talculate/package.nix b/pkgs/by-name/ta/talculate/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    hash = "sha256-/Yismklb8crFtzsB6dMHoNc6PvzRPCU5pFbESbxzsFQ=";
> +  };
> +
> +  build-system = [
> +    python3.pkgs.poetry-core
> +  ];
> +
> +  doCheck = false;

> You need to specify why build checks are disabled

They are disabled because the tests fail on both textual and tree-sitter.

https://github.com/NixOS/nixpkgs/pull/425777
