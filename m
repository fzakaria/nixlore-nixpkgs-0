From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-zsh-plugin: init at 1.0.0-unstable-2025-12-15
Date: Wed, 07 Jan 2026 16:08:09 +0000
Message-ID: <477783.rc2669072824@nixpkgs.nixlore.dev>
In-Reply-To: <477783.patch.9e2f7f604240@nixpkgs.nixlore.dev>
References: <477783@nixpkgs.nixlore.dev> <477783.patch.9e2f7f604240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477783#discussion_r2669072824
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-zsh-plugin/package.nix b/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "unixorn";
> +    repo = "fzf-zsh-plugin";
> +    rev = "cdd9d5cc3b41a3a390a0fb8605c40de652da6309";
> +    hash = "sha256-i6qoaMWVofhD3K6/RaaNatzA2aokiNQ5ilqmahprJFU=";
> +  };
> +

```suggestion

  strictDeps = true;
  
  buildInputs = [
    bash
    zsh
  ];
```

This is for fixing up shebang. https://github.com/unixorn/fzf-zsh-plugin/blob/main/bin/fzf-git-branch is zsh.
