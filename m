From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: deprecate `settings.ephemeral_node_inactivity_timeout`
Date: Fri, 10 Jul 2026 05:04:56 +0000
Message-ID: <540175.rc3556484656@nixpkgs.nixlore.dev>
In-Reply-To: <540175.patch.88db3956dd19@nixpkgs.nixlore.dev>
References: <540175@nixpkgs.nixlore.dev> <540175.patch.88db3956dd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540175#discussion_r3556484656
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -110,6 +110,19 @@ in
>                example = "https://myheadscale.example.com:443";
>              };
>  
> +            node = {
> +              ephemeral = {
> +                inactivity_timeout = lib.mkOption {

Why not
```suggestion
            node.ephemeral.inactivity_timeout = lib.mkOption {
```
to make it more concise?
