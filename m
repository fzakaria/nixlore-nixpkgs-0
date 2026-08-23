From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmscon: enforce that at least one monospace font exists
Date: Sun, 23 Aug 2026 03:29:30 +0000
Message-ID: <555476.rc3837617255@nixpkgs.nixlore.dev>
In-Reply-To: <555476.patch.97402c55d60a@nixpkgs.nixlore.dev>
References: <555476@nixpkgs.nixlore.dev> <555476.patch.97402c55d60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555476#discussion_r3837617255
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -160,6 +160,10 @@ in
>      );
>  
>      environment.systemPackages = [ cfg.package ];
> +
> +    # Install at least one monospace font, as otherwise the fallback is DejaVu Sans, a none monospace font

```suggestion
    # Install at least one monospace font, as otherwise the fallback is DejaVu Sans, a non-monospace font
```
