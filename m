From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: disable the full mDNS NSS module by default
Date: Mon, 01 Jun 2026 20:08:22 +0000
Message-ID: <526821.rc3336848736@nixpkgs.nixlore.dev>
In-Reply-To: <526821.patch.e8e86c94e71b@nixpkgs.nixlore.dev>
References: <526821@nixpkgs.nixlore.dev> <526821.patch.e8e86c94e71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526821#discussion_r3336848736
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -262,6 +262,28 @@ in
>        '';
>      };
>  
> +    nssmdns_full = lib.mkOption {

This should be camel case.
