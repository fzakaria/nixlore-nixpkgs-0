From: "manuelVo" <manuelVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eden: init at 0.1.1
Date: Sun, 01 Feb 2026 15:28:41 +0000
Message-ID: <485097.rc2751404190@nixpkgs.nixlore.dev>
In-Reply-To: <485097.patch.8c40c044b6b6@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev> <485097.patch.8c40c044b6b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097#discussion_r2751404190
X-GitHub-Login: manuelVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
> @@ -0,0 +1,229 @@
> [...]
> +    glslang
> +    pkg-config
> +    python3
> +    qt6.qttools
> +    qt6.wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [

In my experiments, all the libraries were linked into Eden statically. So unless I'm missing something all of them can go into `nativeBuildInputs`.
