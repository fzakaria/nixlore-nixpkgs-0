From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installShellFiles: Add nushell support to installShellCompletion
Date: Mon, 04 Aug 2025 15:34:04 +0000
Message-ID: <428168.rc2251852081@nixpkgs.nixlore.dev>
In-Reply-To: <428168.patch.23d3a000714d@nixpkgs.nixlore.dev>
References: <428168@nixpkgs.nixlore.dev> <428168.patch.23d3a000714d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428168#discussion_r2251852081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
> @@ -84,14 +84,16 @@ installManPage() {
> [...]
>  # Or to use shell newline escaping to split a single invocation across multiple lines:
>  #
>  #   installShellCompletion --cmd foobar \
>  #     --bash <($out/bin/foobar --bash-completion) \
>  #     --fish <($out/bin/foobar --fish-completion) \
> -#     --zsh <($out/bin/foobar --zsh-completion)
> +#     --zsh <($out/bin/foobar --zsh-completion) \
> +#     --nushell <($out/bin/foobar --nushell-completion)

```suggestion
#     --nushell <($out/bin/foobar --nushell-completion) \
#     --zsh <($out/bin/foobar --zsh-completion)
```
