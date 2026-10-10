From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: 0-unstable-2026-08-06 -> 0-unstable-2026-10-17
Date: Sat, 10 Oct 2026 21:50:15 +0000
Message-ID: <570847.rc4239326053@nixpkgs.nixlore.dev>
In-Reply-To: <570847.patch.f8c7973f202a@nixpkgs.nixlore.dev>
References: <570847@nixpkgs.nixlore.dev> <570847.patch.f8c7973f202a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570847#discussion_r4239326053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
> @@ -20,62 +20,71 @@
> [...]
> +      -e "/__fzf_git_tmux=.*readlink.*/d" \
> +      fzf-git.tmux
>    '';
>  
>    installPhase = ''
>      install -D fzf-git.sh $out/share/${pname}/fzf-git.sh
>      install -D fzf-git.fish $out/share/${pname}/fzf-git.fish
> +    install -D fzf-git.tmux $out/share/${pname}/fzf-git.tmux

```suggestion
    install -D fzf-git.sh $out/share/fzf-git-sh/fzf-git.sh
    install -D fzf-git.fish $out/share/fzf-git-sh/fzf-git.fish
    install -D fzf-git.tmux $out/share/fzf-git-sh/fzf-git.tmux
```
