From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Fri, 04 Dec 2026 10:59:57 +0000
Message-ID: <597271.rc4798897777@nixpkgs.nixlore.dev>
In-Reply-To: <597271.patch.3ff7b9020a98@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.patch.3ff7b9020a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4798897777
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204105957.HHpxn9wA9Y_slNq9MJXejqfvla8X0mSvDZBCb-yShhM@z>

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -66,12 +129,15 @@ in
> [...]
>          PrivateDevices = true;
>          PrivateMounts = true;
>          PrivateUsers = true;
> +        CapabilityBoundingSet = "";
>          RestrictAddressFamilies = [
>            "AF_INET"
>            "AF_INET6"
> +          "AF_UNIX"

Can bind to unix socket since 0.10.0
