From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatou: init at 0.6.0
Date: Tue, 28 Jul 2026 22:30:09 +0000
Message-ID: <545404.rc3669622688@nixpkgs.nixlore.dev>
In-Reply-To: <545404.rc3653257079@nixpkgs.nixlore.dev>
References: <545404@nixpkgs.nixlore.dev> <545404.rc3653257079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545404#discussion_r3669622688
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

Thanks for the explanation! Fixed now.
