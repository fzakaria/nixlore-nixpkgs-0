From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 2.0.0 -> 2.1.0
Date: Mon, 07 Sep 2026 16:45:56 +0000
Message-ID: <553426.rc3951496615@nixpkgs.nixlore.dev>
In-Reply-To: <553426.rc3814653295@nixpkgs.nixlore.dev>
References: <553426@nixpkgs.nixlore.dev> <553426.rc3814653295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553426#discussion_r3951496615
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/himalaya/package.nix b/pkgs/by-name/hi/himalaya/package.nix
> @@ -14,75 +14,73 @@
> [...]
>        installManPage "$out"/share/man/*
>      ''
>      + lib.optionalString installShellCompletions ''
> -      installShellCompletion --cmd himalaya \
> -        --bash "$out"/share/completions/himalaya.bash \
> -        --fish "$out"/share/completions/himalaya.fish \
> -        --zsh "$out"/share/completions/_himalaya
> +      installShellCompletion --cmd ${finalAttrs.pname} \

Not really, the executable (at least for Himalaya) is stable. But at Pimalaya there are many other tools, and it's easy to find a bad copy-paste from another project. But I understand the argument of hardcoded.
