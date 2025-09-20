From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Sat, 20 Sep 2025 13:15:02 +0000
Message-ID: <444603.rc2365626556@nixpkgs.nixlore.dev>
In-Reply-To: <444603.patch.4259a9ca28d2@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.patch.4259a9ca28d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2365626556
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix
> @@ -8,7 +8,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "bc-decaf";
> -  version = "unstable-2022-07-20";
> +  version = "unstable-2025-06-25";

Per the README, [this version needs to start with a number](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning).
