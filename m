From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: tunnel improvements
Date: Wed, 24 Sep 2025 17:12:55 +0000
Message-ID: <445820.rc2376478667@nixpkgs.nixlore.dev>
In-Reply-To: <445820.patch.88c482461755@nixpkgs.nixlore.dev>
References: <445820@nixpkgs.nixlore.dev> <445820.patch.88c482461755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445820#discussion_r2376478667
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -106,10 +106,6 @@ let
>          description = "Number of ElGamal/AES tags to send.";
>          default = 40;
>        };
> -      destination = mkOption {

I guess we don't need `mkRemovedOptionModule`?
