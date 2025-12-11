From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bob-nvim: init at 4.1.6
Date: Thu, 11 Dec 2025 20:49:13 +0000
Message-ID: <469880.rc2612022570@nixpkgs.nixlore.dev>
In-Reply-To: <469880.patch.24392eba9897@nixpkgs.nixlore.dev>
References: <469880@nixpkgs.nixlore.dev> <469880.patch.24392eba9897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469880#discussion_r2612022570
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bob-nvim/package.nix b/pkgs/by-name/bo/bob-nvim/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      --bash <($out/bin/bob complete bash) \
> +      --fish <($out/bin/bob complete fish) \
> +      --zsh <($out/bin/bob complete zsh) \
> +      --nushell <($out/bin/bob complete nushell)
> +  '';
> +
> +  meta = {
> +    description = "A version manager for neovim";

```suggestion
    description = "Version manager for neovim";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
