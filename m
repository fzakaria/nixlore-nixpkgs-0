From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Sun, 12 Apr 2026 11:25:39 +0000
Message-ID: <444137.rc3069387802@nixpkgs.nixlore.dev>
In-Reply-To: <444137.patch.6c19e12a2171@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev> <444137.patch.6c19e12a2171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#discussion_r3069387802
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -257,6 +257,8 @@
>    ./programs/lazygit.nix
>    ./programs/less.nix
>    ./programs/liboping.nix
> +  ./programs/librepods.nix
> +  ./programs/light.nix

The light.nix module was added here but I don't see it in the commits. I'm guessing that's not intentional.
