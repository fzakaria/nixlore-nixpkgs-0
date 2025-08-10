From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvs: init at 1.10.6
Date: Sun, 10 Aug 2025 05:39:45 +0000
Message-ID: <432062.rc2265123260@nixpkgs.nixlore.dev>
In-Reply-To: <432062.patch.2d8d13ae35fb@nixpkgs.nixlore.dev>
References: <432062@nixpkgs.nixlore.dev> <432062.patch.2d8d13ae35fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432062#discussion_r2265123260
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvs/package.nix b/pkgs/by-name/nv/nvs/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --bash <($out/bin/nvs completion bash) \
> +      --fish <($out/bin/nvs completion fish) \
> +      --zsh <($out/bin/nvs completion zsh)
> +  '';
> +
> +  meta = {
> +    mainProgram = "nvs";
> +    description = "Lightweight Neovim Version & Config Manager CLI tool to install, switch, list, uninstall, and reset Neovim versions.";

```suggestion
    description = "Lightweight Neovim Version & Config Manager CLI tool to install, switch, list, uninstall, and reset Neovim versions";
```
Not end with a period
