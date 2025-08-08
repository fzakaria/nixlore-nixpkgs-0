From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvs: init at 1.10.6
Date: Fri, 08 Aug 2025 18:38:47 +0000
Message-ID: <432062.rc2263760371@nixpkgs.nixlore.dev>
In-Reply-To: <432062.patch.2d8d13ae35fb@nixpkgs.nixlore.dev>
References: <432062@nixpkgs.nixlore.dev> <432062.patch.2d8d13ae35fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432062#discussion_r2263760371
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvs/package.nix b/pkgs/by-name/nv/nvs/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --bash <($out/bin/nvs completion bash) \
> +      --fish <($out/bin/nvs completion fish) \
> +      --zsh <($out/bin/nvs completion zsh)
> +  '';
> +
> +  meta = {
> +    mainProgram = "nvs";
> +    description = "A lightweight Neovim Version & Config Manager CLI tool to install, switch, list, uninstall, and reset Neovim versions.";

Please don't start with an indefinite article (A/An).
