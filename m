From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Gracefully reload the ACME certificates
Date: Mon, 15 Jun 2026 01:56:15 +0000
Message-ID: <529919.rc3410671104@nixpkgs.nixlore.dev>
In-Reply-To: <529919.patch.6d544c679c82@nixpkgs.nixlore.dev>
References: <529919@nixpkgs.nixlore.dev> <529919.patch.6d544c679c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529919#discussion_r3410671104
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -479,5 +479,8 @@ in
>      '';
>    };
>  
> -  meta.maintainers = with lib.maintainers; [ felixsinger ];
> +  meta.maintainers = with lib.maintainers; [
> +    felixsinger
> +    ldesgoui

I don't know why the other thread was marked as resolved, because it's not. Please restore the original state, since @rhendric confirmed my request. Maintainers have to work well together and thus I see it as requirement that they know each other through at least issues and pull requests they have both worked on in the past. This is not the case at the moment.
