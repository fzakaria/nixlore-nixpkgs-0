From: "Lunitur" <Lunitur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Thu, 20 Aug 2026 11:09:07 +0000
Message-ID: <544393.rc3820967156@nixpkgs.nixlore.dev>
In-Reply-To: <544393.rc3820800655@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.rc3820800655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3820967156
X-GitHub-Login: Lunitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,181 @@
> [...]
> +        in {option}`users.users`. Lingering is enabled automatically so the
> +        server can run without an active login session.
> +      '';
> +    };
> +
> +    settings = lib.mkOption {
> +      type = tomlFormat.type;
> +      default = { };

It would.
