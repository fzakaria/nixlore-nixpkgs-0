From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tdarr: init module
Date: Thu, 19 Mar 2026 05:11:26 +0000
Message-ID: <495417.rc2957896460@nixpkgs.nixlore.dev>
In-Reply-To: <495417.rc2881140793@nixpkgs.nixlore.dev>
References: <495417@nixpkgs.nixlore.dev> <495417.rc2881140793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495417#discussion_r2957896460
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr/node.nix b/nixos/modules/services/misc/tdarr/node.nix
> @@ -0,0 +1,237 @@
> [...]
> +          Type = "simple";
> +          User = cfg.user;
> +          Group = cfg.group;
> +          ExecStartPre = pkgs.writeShellScript "tdarr-node-${nodeId}-pre" ''
> +            ${pkgs.coreutils}/bin/install -m 644 \
> +              ${nodeConfigFile} \
> +              ${toString nodeCfg.dataDir}/configs/Tdarr_Node_Config.json
> +          '';

I,, don't quite remember if I'm honest. Was two weeks ago now and my memory is not the best. There would have been some reason I did that. I'll try to look at it again
