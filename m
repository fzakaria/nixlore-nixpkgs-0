From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Sat, 19 Sep 2026 07:43:44 +0000
Message-ID: <495303.rc4052575682@nixpkgs.nixlore.dev>
In-Reply-To: <495303.rc2879808692@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev> <495303.rc2879808692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#discussion_r4052575682
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -366,6 +366,69 @@ let
>              done
>            '';
>      };
> +
> +  secretOptionType =
> +    let
> +      contractSecretsType = types.submodule {

github does not allow me to mark this thread as resolved 😐
