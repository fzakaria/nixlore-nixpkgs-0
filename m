From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] litestream: 0.3.14 -> 0.5.10
Date: Mon, 06 Apr 2026 17:04:55 +0000
Message-ID: <500605.rc3040607679@nixpkgs.nixlore.dev>
In-Reply-To: <500605.patch.352d41c5d9af@nixpkgs.nixlore.dev>
References: <500605@nixpkgs.nixlore.dev> <500605.patch.352d41c5d9af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500605#discussion_r3040607679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/litestream.nix b/nixos/tests/litestream.nix
> @@ -11,38 +15,45 @@
>        services.litestream = {
>          enable = true;
>          settings = {
> +          socket = {
> +            enabled = true;
> +            path = "${socketPath}";

```suggestion
            path = socketPath;
```
