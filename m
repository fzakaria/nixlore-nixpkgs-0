From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Mon, 16 Mar 2026 06:18:12 +0000
Message-ID: <495256.rc2938376744@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc2938140620@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc2938140620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2938376744
X-GitHub-Login: xinyangli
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

I did a quick search in the systemd repository but could not find any mention of DynamicGroup. https://github.com/search?q=repo%3Asystemd%2Fsystemd%20DynamicGroup&type=code

Do you have a link or some documentation for it?
