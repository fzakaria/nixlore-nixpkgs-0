From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code-bin: init at 0.0.12
Date: Mon, 15 Sep 2025 12:08:10 +0000
Message-ID: <442843.rc2348788912@nixpkgs.nixlore.dev>
In-Reply-To: <442843.rc2348585610@nixpkgs.nixlore.dev>
References: <442843@nixpkgs.nixlore.dev> <442843.rc2348585610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442843#discussion_r2348788912
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code-bin/package.nix b/pkgs/by-name/qw/qwen-code-bin/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    nodejs
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D "$src" "$out/bin/qwen"

Sorry，i don't really understand this, can you explain it in more detail?
