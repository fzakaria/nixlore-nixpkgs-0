From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Tue, 17 Feb 2026 15:05:41 +0000
Message-ID: <471684.rc2817530842@nixpkgs.nixlore.dev>
In-Reply-To: <471684.rc2814480954@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev> <471684.rc2814480954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#discussion_r2817530842
X-GitHub-Login: SchweGELBin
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

Thank you! I'll look at it when I have time.
