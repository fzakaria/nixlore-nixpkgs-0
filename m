From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installShellFiles: Add nushell support to installShellCompletion
Date: Sun, 03 Aug 2025 22:33:45 +0000
Message-ID: <428168.rc2250160755@nixpkgs.nixlore.dev>
In-Reply-To: <428168.patch.c2f9c14b9d24@nixpkgs.nixlore.dev>
References: <428168@nixpkgs.nixlore.dev> <428168.patch.c2f9c14b9d24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428168#discussion_r2250160755
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installShellFiles.section.md b/doc/hooks/installShellFiles.section.md
> @@ -78,8 +78,9 @@ zsh).
>      installShellCompletion --bash --name foobar.bash share/completions.bash
>      installShellCompletion --fish --name foobar.fish share/completions.fish
>      installShellCompletion --zsh --name _foobar share/completions.zsh
> +    installShellCompletion --nushell --name foobar share/completions.nu
>      # implicit behavior
> -    installShellCompletion share/completions/foobar.{bash,fish,zsh}
> +    installShellCompletion share/completions/foobar.{bash,fish,zsh, nu}

Is the space intentional?

```suggestion
    installShellCompletion share/completions/foobar.{bash,fish,zsh,nu}
```
