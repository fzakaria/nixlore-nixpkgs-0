From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installShellFiles: Add nushell support to installShellCompletion
Date: Mon, 04 Aug 2025 15:33:12 +0000
Message-ID: <428168.rc2251850093@nixpkgs.nixlore.dev>
In-Reply-To: <428168.patch.c2f9c14b9d24@nixpkgs.nixlore.dev>
References: <428168@nixpkgs.nixlore.dev> <428168.patch.c2f9c14b9d24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428168#discussion_r2251850093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installShellFiles.section.md b/doc/hooks/installShellFiles.section.md
> @@ -104,7 +105,8 @@ failure. To prevent this, guard the completion generation commands.
>      installShellCompletion --cmd foobar \
>        --bash <($out/bin/foobar --bash-completion) \
>        --fish <($out/bin/foobar --fish-completion) \
> -      --zsh <($out/bin/foobar --zsh-completion)
> +      --zsh <($out/bin/foobar --zsh-completion) \
> +      --nushell <($out/bin/foobar --nushell-completion) \

```suggestion
      --nushell <($out/bin/foobar --nushell-completion) \
      --zsh <($out/bin/foobar --zsh-completion)
```
