From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {libtransmission_3,transmission_3{,-gtk,-qt,_noSystemd},torrential}: drop
Date: Tue, 28 Oct 2025 18:14:35 +0000
Message-ID: <456060.rc2470589708@nixpkgs.nixlore.dev>
In-Reply-To: <456060.rc2468457400@nixpkgs.nixlore.dev>
References: <456060@nixpkgs.nixlore.dev> <456060.rc2468457400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456060#discussion_r2470589708
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/transmission.nix b/nixos/tests/transmission.nix
> @@ -1,23 +1,20 @@
> [...]
> -        security.apparmor.enable = true;
> +      security.apparmor.enable = true;
>  
> -        services.transmission.enable = true;
> -        services.transmission.package = transmission;
> -      };
> +      services.transmission.enable = true;
> +    };

Sure, dropped that.
