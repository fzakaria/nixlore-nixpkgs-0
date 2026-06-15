From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Gracefully reload the ACME certificates
Date: Mon, 15 Jun 2026 03:21:00 +0000
Message-ID: <529919.rc3410844114@nixpkgs.nixlore.dev>
In-Reply-To: <529919.rc3410719383@nixpkgs.nixlore.dev>
References: <529919@nixpkgs.nixlore.dev> <529919.rc3410719383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529919#discussion_r3410844114
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -360,6 +361,10 @@ in
>            -o /run/murmur/murmurd.ini \
>            -i ${configFile}
>        '';
> +      reload = ''

I can't resolve the thread, but I'm good.
