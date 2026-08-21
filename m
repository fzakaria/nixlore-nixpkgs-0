From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Fri, 21 Aug 2026 16:32:46 +0000
Message-ID: <550046.rc3831959479@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.1f735e93754e@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.1f735e93754e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3831959479
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/greenlight.nix b/nixos/tests/greenlight.nix
> @@ -0,0 +1,53 @@
> [...]
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +{
> +  name = "greenlight";
> +  meta.maintainers = with lib.maintainers; [ onny ];

nit: 
```suggestion
  meta.maintainers = [ lib.maintainers.onny ];
```
