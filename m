From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gita: 0.16.6.1 -> 0.16.8.2
Date: Wed, 03 Dec 2025 03:42:47 +0000
Message-ID: <467355.rc2583519554@nixpkgs.nixlore.dev>
In-Reply-To: <467355.patch.677ed6ce93ac@nixpkgs.nixlore.dev>
References: <467355@nixpkgs.nixlore.dev> <467355.patch.677ed6ce93ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467355#discussion_r2583519554
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gita/package.nix b/pkgs/by-name/gi/gita/package.nix
> @@ -1,42 +1,65 @@
> [...]
> +  '';
>  
>    postInstall = ''
> -    installShellCompletion --bash --name gita ${src}/.gita-completion.bash
> -    installShellCompletion --zsh --name gita ${src}/.gita-completion.zsh
> +    installShellCompletion --bash --name gita ${src}/auto-completion/bash/.gita-completion.bash
> +    installShellCompletion --fish --name gita ${src}/auto-completion/fish/gita.fish
> +    installShellCompletion --zsh --name gita ${src}/auto-completion/zsh/.gita-completion.zsh

```suggestion
    installShellCompletion --bash --name gita auto-completion/bash/.gita-completion.bash
    installShellCompletion --fish --name gita auto-completion/fish/gita.fish
    installShellCompletion --zsh --name gita auto-completion/zsh/.gita-completion.zsh
```
