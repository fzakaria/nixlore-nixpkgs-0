From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make systemd-nspawn@.service optional
Date: Sat, 06 Dec 2025 05:06:58 +0000
Message-ID: <468325.rc2594523643@nixpkgs.nixlore.dev>
In-Reply-To: <468325.rc2594516419@nixpkgs.nixlore.dev>
References: <468325@nixpkgs.nixlore.dev> <468325.rc2594516419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468325#discussion_r2594523643
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -181,7 +181,7 @@ let
>      "machines.target"
>      "systemd-machined.service"
>    ]
> -  ++ [
> +  ++ optionals.cfg.package.withNpawn [

Thanks
