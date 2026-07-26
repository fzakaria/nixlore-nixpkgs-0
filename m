From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatou: init at 0.6.0
Date: Sun, 26 Jul 2026 21:03:42 +0000
Message-ID: <545404.rc3653428187@nixpkgs.nixlore.dev>
In-Reply-To: <545404.rc3653257079@nixpkgs.nixlore.dev>
References: <545404@nixpkgs.nixlore.dev> <545404.rc3653257079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545404#discussion_r3653428187
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    installShellCompletion --cmd fatou \
> +      --bash target/completions/fatou.bash \
> +      --fish target/completions/fatou.fish \
> +      --zsh target/completions/_fatou
> +
> +    installManPage target/man/*
> +  '';
> +

Thanks, but are you sure this is necessary? I have another Rust package here on nixpkgs and the bot never has any problems updating it automatically. If I understand the docs correctly, this only means that [nix-update](https://github.com/Mic92/nix-update) will be used instead of `nixpkgs-update`?
