From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Fri, 20 Feb 2026 00:07:11 +0000
Message-ID: <461327.rc2830736008@nixpkgs.nixlore.dev>
In-Reply-To: <461327.patch.d4282ed5a1b8@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev> <461327.patch.d4282ed5a1b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#discussion_r2830736008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -44,7 +44,19 @@ in
>      };
>  
>      environment = lib.mkOption {
> -      type = lib.types.attrsOf lib.types.str;
> +      type = lib.types.submodule {

good change!
