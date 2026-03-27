From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fs-watcher-lsp: init at 0.1.0
Date: Fri, 27 Mar 2026 09:38:41 +0000
Message-ID: <503907.rc2999957449@nixpkgs.nixlore.dev>
In-Reply-To: <503907.patch.54d7fa089bb2@nixpkgs.nixlore.dev>
References: <503907@nixpkgs.nixlore.dev> <503907.patch.54d7fa089bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503907#discussion_r2999957449
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fs-watcher-lsp/package.nix b/pkgs/by-name/fs/fs-watcher-lsp/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    crateName = "fs_watcher_lsp";
> +    hash = "sha256-zahbi8RK8aDHcVOzIk5fCIh57+SjMGAVtUvtKhpMvF0=";
> +  };
> +
> +  cargoHash = "sha256-w1i19IV/tjyl+W0NIjjbB0R9UpGrAUuK/yWbOZUKPUA=";
> +
> +  nativeBuildInputs = [
> +    installShellFiles

```suggestion
```
This package does not provide shell files, do correct me if I'm wrong.
