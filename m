From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: add nginx support
Date: Tue, 21 Apr 2026 20:37:15 +0000
Message-ID: <490234.rc3120173399@nixpkgs.nixlore.dev>
In-Reply-To: <490234.patch.0011ddd37d69@nixpkgs.nixlore.dev>
References: <490234@nixpkgs.nixlore.dev> <490234.patch.0011ddd37d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490234#discussion_r3120173399
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -28,6 +28,20 @@ in
> [...]
>  
> +    nginx = {
> +      enable = lib.mkOption {
> +        default = false;
> +        type = lib.types.bool;
> +        description = "Whether to set up an nginx virtual host.";
> +      };
> +

```suggestion
    port = lib.mkOption {
        type = lib.types.port;
        default = 2586;
        description = "Internal port for ntfy to listen to.";
    };
```
