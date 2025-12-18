From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlit-tui: init at 1.0.1
Date: Thu, 18 Dec 2025 22:25:02 +0000
Message-ID: <472154.rc2632837391@nixpkgs.nixlore.dev>
In-Reply-To: <472154.rc2632816687@nixpkgs.nixlore.dev>
References: <472154@nixpkgs.nixlore.dev> <472154.rc2632816687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472154#discussion_r2632837391
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlit-tui/package.nix b/pkgs/by-name/sq/sqlit-tui/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    pytest-asyncio
> +    uv
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    keyring
> +  ];

Because upstream .SRCINFO misses it, however they do list it in the PKGBUILD. My bad !
