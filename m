From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sandhole: init module
Date: Fri, 02 Jan 2026 09:31:08 +0000
Message-ID: <476020.rc2657258381@nixpkgs.nixlore.dev>
In-Reply-To: <476020.rc2657109311@nixpkgs.nixlore.dev>
References: <476020@nixpkgs.nixlore.dev> <476020.rc2657109311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476020#discussion_r2657258381
X-GitHub-Login: EpicEric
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

I wasn't aware of the DynamicUser option, I will look into it.
