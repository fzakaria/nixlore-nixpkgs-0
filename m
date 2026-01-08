From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Thu, 08 Jan 2026 23:33:43 +0000
Message-ID: <465906.rc2674253950@nixpkgs.nixlore.dev>
In-Reply-To: <465906.rc2596598419@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev> <465906.rc2596598419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#discussion_r2674253950
X-GitHub-Login: nikstur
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

That makes me feel like you don't want to support this long-term?
