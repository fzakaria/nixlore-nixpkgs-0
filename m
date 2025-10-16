From: "mgrrx" <mgrrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow disabling the sudoers rule of SSM
Date: Thu, 16 Oct 2025 20:27:33 +0000
Message-ID: <447125.rc2437382599@nixpkgs.nixlore.dev>
In-Reply-To: <447125.rc2387353908@nixpkgs.nixlore.dev>
References: <447125@nixpkgs.nixlore.dev> <447125.rc2387353908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447125#discussion_r2437382599
X-GitHub-Login: mgrrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/amazon-ssm-agent.nix b/nixos/modules/services/misc/amazon-ssm-agent.nix
> @@ -43,6 +43,7 @@ in
>  
>    options.services.amazon-ssm-agent = {
>      enable = lib.mkEnableOption "Amazon SSM agent";
> +    disableSudoersRule = lib.mkEnableOption "Whether to disable automatic generation of sudoers entry";

Any update on this @SuperSandro2000 ?
