From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvrs: init at 0.1.9
Date: Sun, 02 Nov 2025 18:32:35 +0000
Message-ID: <452082.rc2484945794@nixpkgs.nixlore.dev>
In-Reply-To: <452082.patch.9352b6337501@nixpkgs.nixlore.dev>
References: <452082@nixpkgs.nixlore.dev> <452082.patch.9352b6337501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452082#discussion_r2484945794
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nvrs.nix b/nixos/modules/programs/nvrs.nix
> @@ -0,0 +1,46 @@
> +{
> +  lib,
> +  pkgs,
> +  config,
> +  ...
> +}:
> +
> +let

```suggestion
let
  cfg = config.programs.nvrs;
```
Nitpick, but I'd add this and use it instead of explicitly referencing `config.programs.nvrs` everywhere
