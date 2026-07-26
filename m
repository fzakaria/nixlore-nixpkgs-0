From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arity: init at 0.13.0
Date: Sun, 26 Jul 2026 21:04:36 +0000
Message-ID: <545402.rc3653429685@nixpkgs.nixlore.dev>
In-Reply-To: <545402.rc3653405716@nixpkgs.nixlore.dev>
References: <545402@nixpkgs.nixlore.dev> <545402.rc3653405716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545402#discussion_r3653429685
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arity/package.nix b/pkgs/by-name/ar/arity/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    installShellCompletion --cmd arity \
> +      --bash target/completions/arity.bash \
> +      --fish target/completions/arity.fish \
> +      --zsh target/completions/_arity
> +
> +    installManPage target/man/*
> +  '';
> +

Please see https://github.com/NixOS/nixpkgs/pull/545404#discussion_r3653428187 (for reference)
