From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] treewide: install nushell completions
Date: Mon, 19 Oct 2026 10:14:41 +0000
Message-ID: <575942.rc4312626501@nixpkgs.nixlore.dev>
In-Reply-To: <575942.patch.78e904cb5b02@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev> <575942.patch.78e904cb5b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942#discussion_r4312626501
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asdf-vm/package.nix b/pkgs/by-name/as/asdf-vm/package.nix
> @@ -46,7 +46,8 @@ buildGoModule (finalAttrs: {
>      installShellCompletion --cmd asdf \
>        --bash <($out/bin/asdf completion bash) \
>        --fish <($out/bin/asdf completion fish) \
> -      --zsh <($out/bin/asdf completion zsh)
> +      --zsh <($out/bin/asdf completion zsh) \
> +      --nushell <($out/bin/asdf completion nushell)

there would be less line diff (just +29 instead of +58 -29) if you put the completions in alphabetical order
```suggestion
      --nushell <($out/bin/asdf completion nushell) \
      --zsh <($out/bin/asdf completion zsh)
```
same for all other files
