From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config-lsp: init at 0.3.4
Date: Sun, 27 Jul 2025 07:21:48 +0000
Message-ID: <428713.rc2233821119@nixpkgs.nixlore.dev>
In-Reply-To: <428713.patch.aee3fb3085fc@nixpkgs.nixlore.dev>
References: <428713@nixpkgs.nixlore.dev> <428713.patch.aee3fb3085fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428713#discussion_r2233821119
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/config-lsp/package.nix b/pkgs/by-name/co/config-lsp/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Finally a LSP for your config files: gitconfig, fstab, aliases, hosts, wireguard, ssh_config, sshd_config, and more to come!";
> +    homepage = "https://git.myzel394.app/Myzel394/config-lsp";
> +    platforms = lib.platforms.all;
> +    maintainers = with maintainers; [ myzel394 ];
> +    mainProgram = "config-lsp";
> +  };

```suggestion
  meta = {
    description = "Finally an LSP for your config files";
    homepage = "https://git.myzel394.app/Myzel394/config-lsp";
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [ myzel394 ];
    mainProgram = "config-lsp";
  };
```
