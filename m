From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvcat: init at 0.1.5
Date: Sun, 04 Jan 2026 17:18:06 +0000
Message-ID: <475795.rc2659806408@nixpkgs.nixlore.dev>
In-Reply-To: <475795.patch.66a08058a972@nixpkgs.nixlore.dev>
References: <475795@nixpkgs.nixlore.dev> <475795.patch.66a08058a972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475795#discussion_r2659806408
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvcat/package.nix b/pkgs/by-name/nv/nvcat/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    changelog = "https://github.com/brianhuster/nvcat/releases/tag/v${finalAttrs.version}";
> +    license = licenses.asl20;
> +    longDescription = ''
> +      A command-line utility that displays files with Neovim's syntax highlighting in the terminal.
> +    '';
> +    mainProgram = "nvcat";
> +    maintainers = with lib.maintainers; [ olillin ];
> +  };

```suggestion
  meta = {
    description = "`cat` but with syntax highlighting powered by Neovim";
    homepage = "https://github.com/brianhuster/nvcat";
    changelog = "https://github.com/brianhuster/nvcat/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.asl20;
    longDescription = ''
      A command-line utility that displays files with Neovim's syntax highlighting in the terminal.
    '';
    mainProgram = "nvcat";
    maintainers = with lib.maintainers; [ olillin ];
  };
```
