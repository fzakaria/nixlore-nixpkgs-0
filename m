From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ortie: init at 2.1.0
Date: Thu, 13 Aug 2026 00:09:21 +0000
Message-ID: <551635.rc3771312679@nixpkgs.nixlore.dev>
In-Reply-To: <551635.rc3770843466@nixpkgs.nixlore.dev>
References: <551635@nixpkgs.nixlore.dev> <551635.rc3770843466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551635#discussion_r3771312679
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ortie/package.nix b/pkgs/by-name/or/ortie/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +      installManPage "$out"/share/man/*
> +    ''
> +    + lib.optionalString installShellCompletions ''
> +      installShellCompletion --cmd ortie \
> +        --bash "$out"/share/completions/ortie.bash \
> +        --fish "$out"/share/completions/ortie.fish \
> +        --zsh "$out"/share/completions/_ortie
> +    '';

Interesting, thanks for the precision. I pushed sth similar, cross-compilation still works. Looks neater this way!
