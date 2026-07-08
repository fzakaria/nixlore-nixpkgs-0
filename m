From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/image/repart: add option for passing env
Date: Wed, 08 Jul 2026 04:03:19 +0000
Message-ID: <538774.rc3541128251@nixpkgs.nixlore.dev>
In-Reply-To: <538774.rc3527406959@nixpkgs.nixlore.dev>
References: <538774@nixpkgs.nixlore.dev> <538774.rc3527406959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538774#discussion_r3541128251
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -390,6 +397,7 @@ in
>                  imageSize
>                  sectorSize
>                  finalPartitions
> +                env
>                  ;
>                inherit fileSystems definitionsDirectory mkfsEnv;

@RadxaYuntian Thanks for being clear! I've updated it now, and so the change is a lot more minimal with your advice.
