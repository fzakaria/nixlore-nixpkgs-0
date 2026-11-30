From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add machine-learning.{host,port} options
Date: Mon, 30 Nov 2026 00:10:56 +0000
Message-ID: <595291.rc4733854150@nixpkgs.nixlore.dev>
In-Reply-To: <595291.patch.2b4f28d5a2a7@nixpkgs.nixlore.dev>
References: <595291@nixpkgs.nixlore.dev> <595291.patch.2b4f28d5a2a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595291#discussion_r4733854150
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -234,6 +234,21 @@ in
>          // {
>            default = true;
>          };
> +      host = mkOption {
> +        type = types.str;
> +        default = "localhost";
> +        example = ""; # all interfaces
> +        # See comment for services.immich.port

```suggestion
        # See comment for services.immich.host
```
