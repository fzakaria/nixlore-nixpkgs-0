From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Thu, 01 Oct 2026 20:33:14 +0000
Message-ID: <544112.rc4160184654@nixpkgs.nixlore.dev>
In-Reply-To: <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r4160184654
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/scholarsome.nix b/nixos/tests/web-apps/scholarsome.nix
> @@ -0,0 +1,34 @@
> [...]
> +  name = "scholarsome";
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ vitto4 ];
> +  };
> +
> +  nodes.machine =
> +    { ... }:

```suggestion
```
