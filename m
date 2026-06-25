From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/systemd: add many Varlink APIs since v260
Date: Thu, 25 Jun 2026 07:49:12 +0000
Message-ID: <533730.rc3472730728@nixpkgs.nixlore.dev>
In-Reply-To: <533730.rc3459798254@nixpkgs.nixlore.dev>
References: <533730@nixpkgs.nixlore.dev> <533730.rc3459798254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533730#discussion_r3472730728
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/repart.nix b/nixos/modules/system/boot/systemd/repart.nix
> @@ -140,7 +140,7 @@ in
>      };
>    };
>  
> -  config = lib.mkIf (cfg.enable || initrdCfg.enable) {

We discussed it in private and sorted it out.
