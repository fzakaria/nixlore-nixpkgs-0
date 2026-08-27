From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokego: 0.5.2 -> 0.5.6
Date: Thu, 27 Aug 2026 09:58:42 +0000
Message-ID: <556709.rc3870669931@nixpkgs.nixlore.dev>
In-Reply-To: <556709.rc3865281546@nixpkgs.nixlore.dev>
References: <556709@nixpkgs.nixlore.dev> <556709.rc3865281546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556709#discussion_r3870669931
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokego/package.nix b/pkgs/by-name/po/pokego/package.nix
> @@ -29,9 +31,10 @@ buildGoModule (finalAttrs: {
> [...]
>    postInstall = ''
> -    installShellCompletion completions/pokego.bash
> -    installShellCompletion completions/pokego.fish
> -    installShellCompletion completions/pokego.zsh
> +    installShellCompletion --cmd pokego \
> +      --bash <($out/bin/pokego completion bash) \
> +      --fish <($out/bin/pokego completion fish) \
> +      --zsh <($out/bin/pokego completion zsh)

done
