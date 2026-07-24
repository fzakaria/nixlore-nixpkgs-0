From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-classic: init at 8.3.0
Date: Fri, 24 Jul 2026 20:12:36 +0000
Message-ID: <530282.rc3647864600@nixpkgs.nixlore.dev>
In-Reply-To: <530282@nixpkgs.nixlore.dev>
References: <530282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530282#discussion_r3647864600
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/classic.nix b/pkgs/applications/editors/vim/classic.nix
> @@ -0,0 +1,138 @@
> [...]
> +  perl,
> +  pkg-config,
> +  stdenv,
> +  # default vimrc
> +  vimrc ? fetchurl {
> +    name = "default-vimrc";
> +    url = "https://raw.githubusercontent.com/archlinux/svntogit-packages/68f6d131750aa778807119e03eed70286a17b1cb/trunk/archlinux.vim";
> +    sha256 = "18ifhv5q9prd175q3vxbqf6qyvkk6bc7d2lhqdk0q78i68kv9y0c";

```suggestion
    hash = "sha256-DPi0JzIRHQxmw5CKdtgyc26PjcOr74HLCS3fhMuGLqI=";
```
