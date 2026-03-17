From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Tue, 17 Mar 2026 02:09:34 +0000
Message-ID: <495256.rc2943965012@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc2938140620@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc2938140620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2943965012
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,141 @@
> [...]
> +      // cfg.environment;
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        DynamicUser = true;
> +        DynamicGroup = true;

Its my fault. There is no DynamicGroup. Thanks.
