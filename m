From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_48_=E2=86=92_49?=
Date: Thu, 20 Nov 2025 16:27:08 +0000
Message-ID: <440720.rc2546758377@nixpkgs.nixlore.dev>
In-Reply-To: <440720.patch.23a2bfcf8a4b@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev> <440720.patch.23a2bfcf8a4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720#discussion_r2546758377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -183,10 +183,44 @@ in
>        name = "gdm";
>        uid = config.ids.uids.gdm;
>        group = "gdm";
> -      home = "/run/gdm";
>        description = "GDM user";
>      };
>  
> +    users.users.gdm-greeter = {

We could easily generate this list, instead of copy&pasting it.
