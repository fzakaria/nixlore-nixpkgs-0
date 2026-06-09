From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Gracefully reload the ACME certificates
Date: Tue, 09 Jun 2026 22:48:48 +0000
Message-ID: <529919.rc3384326004@nixpkgs.nixlore.dev>
In-Reply-To: <529919.patch.6d544c679c82@nixpkgs.nixlore.dev>
References: <529919@nixpkgs.nixlore.dev> <529919.patch.6d544c679c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529919#discussion_r3384326004
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -474,5 +478,8 @@ in
>      '';
>    };
>  
> -  meta.maintainers = with lib.maintainers; [ felixsinger ];
> +  meta.maintainers = with lib.maintainers; [
> +    felixsinger
> +    ldesgoui

Please don't just add yourself like that, like without mentioning it **anywhere** and without discussing it with me beforehand. I would like to know the people I'm working with and how they work. So we might look at it at some later point, but for now I would like to ask you to restore the original state.

Edit: Ah, you added a dedicated commit meanwhile. However, I'm still not good with this.
