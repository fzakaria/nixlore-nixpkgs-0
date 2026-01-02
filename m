From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sandhole: init module
Date: Fri, 02 Jan 2026 12:03:36 +0000
Message-ID: <476020.rc2657602850@nixpkgs.nixlore.dev>
In-Reply-To: <476020.rc2657109311@nixpkgs.nixlore.dev>
References: <476020@nixpkgs.nixlore.dev> <476020.rc2657109311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476020#discussion_r2657602850
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sandhole.nix b/nixos/modules/services/networking/sandhole.nix
> @@ -0,0 +1,163 @@
> [...]
> +    users = {
> +      groups.${name} = { };
> +      users.${name} = {
> +        description = "Sandhole daemon user";
> +        group = name;
> +        isSystemUser = true;
> +      };
> +    };

If using `DynamicUser` is not possible, then you should provide the attribute for the `user` and the `group`.
