From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydroxide: init module
Date: Sun, 21 Sep 2025 12:12:31 +0000
Message-ID: <444924.rc2366203068@nixpkgs.nixlore.dev>
In-Reply-To: <444924.patch.b37f3402501d@nixpkgs.nixlore.dev>
References: <444924@nixpkgs.nixlore.dev> <444924.patch.b37f3402501d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444924#discussion_r2366203068
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/hydroxide.nix b/nixos/modules/services/mail/hydroxide.nix
> @@ -0,0 +1,236 @@
> [...]
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = "hydroxide";
> +
> +        Restart = "on-failure";
> +        RestartSec = 5;
> +
> +        LoadCredential = "auth:${cfg.authfile}";

TODO: this needs to be conditional
