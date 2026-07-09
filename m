From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Thu, 09 Jul 2026 05:04:54 +0000
Message-ID: <539810.rc3549015847@nixpkgs.nixlore.dev>
In-Reply-To: <539810.rc3548872119@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev> <539810.rc3548872119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#discussion_r3549015847
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1261,6 +1275,12 @@ let
>                        control = "optional";
>                        modulePath = "${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so";
>                      }
> +                    {
> +                      name = "oo7";
> +                      enable = cfg.oo7.enable;
> +                      control = "optional";
> +                      modulePath = "${pkgs.oo7-pam}/lib/security/pam_oo7.so";

Maybe could you share an example of where is `getLib` being used? I haven't seen that before so I don't know how to use it
