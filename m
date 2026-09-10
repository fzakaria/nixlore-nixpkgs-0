From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Thu, 10 Sep 2026 15:04:27 +0000
Message-ID: <552262.rc3980489079@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3980197426@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3980197426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3980489079
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +    ];
> +
> +    dontConfigure = true;
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)

It's somewhat redundant but i've seen it across in other bun Nixpkgs

Let's nuke it
