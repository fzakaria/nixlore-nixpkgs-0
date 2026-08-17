From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: add dbus config for avahi
Date: Mon, 17 Aug 2026 14:10:42 +0000
Message-ID: <548066.rc3796902594@nixpkgs.nixlore.dev>
In-Reply-To: <548066.rc3795794028@nixpkgs.nixlore.dev>
References: <548066@nixpkgs.nixlore.dev> <548066.rc3795794028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548066#discussion_r3796902594
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -255,6 +258,32 @@ in
> [...]
> +
> +    services.avahi = {
> +      enable = true;
> +      publish = {
> +        enable = true;
> +        userServices = true;
> +      };
> +    };

Already expected this
