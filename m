From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 11 Sep 2026 12:48:34 +0000
Message-ID: <560431.rc3989259346@nixpkgs.nixlore.dev>
In-Reply-To: <560431@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r3989259346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -130,41 +152,52 @@ in
> [...]
> +
> +    users = {
> +      groups.moonshine = { };
> +      users.${cfg.user} = {
> +        linger = true;
> +        extraGroups = [ "input" ];
> +      };
> +    };

Can we just keep the alphabetical sorting we had before?
