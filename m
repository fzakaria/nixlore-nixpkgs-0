From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossmacro: align package and module with upstream
Date: Wed, 13 May 2026 10:14:06 +0000
Message-ID: <519633.rc3233315767@nixpkgs.nixlore.dev>
In-Reply-To: <519633.patch.8c94aa97a8e5@nixpkgs.nixlore.dev>
References: <519633@nixpkgs.nixlore.dev> <519633.patch.8c94aa97a8e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519633#discussion_r3233315767
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/crossmacro.nix b/nixos/modules/services/desktops/crossmacro.nix
> @@ -93,12 +93,12 @@ in
>        serviceConfig = {
>          Type = "notify";
>          User = "crossmacro";

why not use DynamicUser=true and add crossmacro, input, and uinput to the systemd SupplementaryGroups= ? this would remove the need for creating the crossmacro user in users.users
