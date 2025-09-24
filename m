From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 14:13:30 +0000
Message-ID: <445583.rc2375950343@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2375823499@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2375823499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2375950343
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ringboard.nix b/nixos/modules/services/misc/ringboard.nix
> @@ -0,0 +1,64 @@
> [...]
> +      serviceConfig = {
> +        Type = "exec";
> +        Restart = "on-failure";
> +        Slice = "ringboard.slice";
> +      };
> +    };
> +
> +    systemd.user.slices.ringboard = {

I have no idea if that is an improvement or not, and if it is, how I should carry it out.
Please provide more detailed instructions.
