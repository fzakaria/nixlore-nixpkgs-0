From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/feishin: init module
Date: Tue, 28 Jul 2026 19:25:59 +0000
Message-ID: <545362.rc3668566278@nixpkgs.nixlore.dev>
In-Reply-To: <545362.rc3668530243@nixpkgs.nixlore.dev>
References: <545362@nixpkgs.nixlore.dev> <545362.rc3668530243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545362#discussion_r3668566278
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/feishin.nix b/nixos/modules/services/web-apps/feishin.nix
> @@ -0,0 +1,161 @@
> [...]
> +
> +  config =
> +    let
> +      resolvedSettings =
> +        cfg.settings
> +        // {
> +          SERVER_URL = cfg.domain;
> +        }

Ah right, good catch, I'll fix this soon.
