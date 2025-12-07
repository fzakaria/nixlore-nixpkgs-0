From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Sun, 07 Dec 2025 21:15:06 +0000
Message-ID: <465906.rc2596610685@nixpkgs.nixlore.dev>
In-Reply-To: <465906.rc2596598419@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev> <465906.rc2596598419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#discussion_r2596610685
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/userborn-static.nix b/nixos/tests/userborn-static.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +in
> +
> +{
> +
> +  name = "userborn-static";
> +
> +  meta.maintainers = with lib.maintainers; [ nikstur ];

eh, don't think it would necessary..
