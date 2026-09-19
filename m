From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Sat, 19 Sep 2026 07:42:52 +0000
Message-ID: <495303.rc4052573952@nixpkgs.nixlore.dev>
In-Reply-To: <495303.rc3715480574@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev> <495303.rc3715480574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#discussion_r4052573952
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
> @@ -0,0 +1,127 @@
> [...]
> +      }
> +    '';
> +    type = attrsOf (
> +      submodule (
> +        { name, ... }:
> +        {
> +          options = {
> +            input = mkOption {

if we were to use a term like `request` then using the same term in those two instances may get less confusing already
