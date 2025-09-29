From: "mgrrx" <mgrrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow disabling the sudoers rule of SSM
Date: Mon, 29 Sep 2025 16:20:37 +0000
Message-ID: <447125.rc2388548227@nixpkgs.nixlore.dev>
In-Reply-To: <447125.rc2387353908@nixpkgs.nixlore.dev>
References: <447125@nixpkgs.nixlore.dev> <447125.rc2387353908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447125#discussion_r2388548227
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

@SuperSandro2000 what about changing the option name to enableSudoersRule but setting the default to true? There's other modules which also have enable-options which default to true...
