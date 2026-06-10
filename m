From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Gracefully reload the ACME certificates
Date: Wed, 10 Jun 2026 00:35:01 +0000
Message-ID: <529919.rc3384702702@nixpkgs.nixlore.dev>
In-Reply-To: <529919.rc3384326004@nixpkgs.nixlore.dev>
References: <529919@nixpkgs.nixlore.dev> <529919.rc3384326004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529919#discussion_r3384702702
X-GitHub-Login: rhendric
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

Lucas, existing maintainers do in fact have the ability to veto prospective maintainers. Though I don't think most maintainers would take it amiss if you add yourself in a distinct commit as your ‘application’.

Felix, don't be a jerk. Your second comment here is not in the spirit of our community values. You're not required to take on strangers as co-maintainers, but that is not carte blanche to be rude to them, even when they are mistaken about how things are done around here.
