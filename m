From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-classic: init at 8.3.0
Date: Sat, 13 Jun 2026 21:28:21 +0000
Message-ID: <530282.rc3408632181@nixpkgs.nixlore.dev>
In-Reply-To: <530282@nixpkgs.nixlore.dev>
References: <530282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530282#discussion_r3408632181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/classic.nix b/pkgs/applications/editors/vim/classic.nix
> @@ -0,0 +1,132 @@
> [...]
> +    url = "https://raw.githubusercontent.com/archlinux/svntogit-packages/68f6d131750aa778807119e03eed70286a17b1cb/trunk/archlinux.vim";
> +    sha256 = "18ifhv5q9prd175q3vxbqf6qyvkk6bc7d2lhqdk0q78i68kv9y0c";
> +  },
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vim-classic";
> +  version = "v8.3.0";

```suggestion
  version = "8.3.0";
```
