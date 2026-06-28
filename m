From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Sun, 28 Jun 2026 11:22:55 +0000
Message-ID: <535695.rc3487785022@nixpkgs.nixlore.dev>
In-Reply-To: <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3487785022
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
> @@ -113,6 +113,19 @@ in
>        defaultText = lib.literalExpression "config.systemd.lib.escapeSystemdExecArgs config.process.argv";
>      };
>  
> +    systemd.mainExecReload = mkOption {
> +      description = ''
> +        TODO
> +      '';
> +      type = types.str;

this should be optional
