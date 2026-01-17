From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Sat, 17 Jan 2026 14:21:47 +0000
Message-ID: <471684.rc2701178999@nixpkgs.nixlore.dev>
In-Reply-To: <471684.rc2698658501@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev> <471684.rc2698658501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#discussion_r2701178999
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/websurfx.nix b/nixos/modules/services/web-apps/websurfx.nix
> @@ -0,0 +1,120 @@
> [...]
> +      Wikipedia = true;
> +      Yahoo = false;
> +    };
> +    proxy = null;
> +  };
> +in
> +{
> +  config = lib.mkIf cfg.enable {

I've created an nginx option that handles this internally, without the need of opening a firewall port.
What do you think?
