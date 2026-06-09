From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Gracefully reload the ACME certificates
Date: Tue, 09 Jun 2026 23:57:47 +0000
Message-ID: <529919.rc3384575029@nixpkgs.nixlore.dev>
In-Reply-To: <529919.rc3384326004@nixpkgs.nixlore.dev>
References: <529919@nixpkgs.nixlore.dev> <529919.rc3384326004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529919#discussion_r3384575029
X-GitHub-Login: ldesgoui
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

I think this interaction is unacceptable and I would like for @NixOS/moderation to intervene, thanks.

In the meantime, please do review the PR
