From: "DerTimonius" <DerTimonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabularis: 0.9.2 -> 0.17.0
Date: Thu, 30 Jul 2026 13:23:01 +0000
Message-ID: <547123.rc3683017754@nixpkgs.nixlore.dev>
In-Reply-To: <547123.rc3676978377@nixpkgs.nixlore.dev>
References: <547123@nixpkgs.nixlore.dev> <547123.rc3676978377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547123#discussion_r3683017754
X-GitHub-Login: DerTimonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
> @@ -13,39 +13,45 @@
>    pkg-config,
>    openssl,
>    nix-update-script,
> +  jq,
> +  moreutils,

I tried to remove the updater from the tauri config with jq, didn't work, forgot to remove it, sorry
