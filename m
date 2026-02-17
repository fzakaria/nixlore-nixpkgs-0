From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Tue, 17 Feb 2026 00:27:16 +0000
Message-ID: <471684.rc2814480954@nixpkgs.nixlore.dev>
In-Reply-To: <471684.patch.b99f23b3f606@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev> <471684.patch.b99f23b3f606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#discussion_r2814480954
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/websurfx.nix b/nixos/modules/services/web-apps/websurfx.nix
> @@ -0,0 +1,127 @@
> [...]
> +        };
> +        port = lib.mkOption {
> +          default = 4568;
> +          description = "Websurfx Redis port";
> +          type = lib.types.port;
> +        };
> +      };
> +      settings = lib.mkOption {

To properly handle freeform settings, see rfc42: https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md
