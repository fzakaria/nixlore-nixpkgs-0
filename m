From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Thu, 20 Aug 2026 10:43:33 +0000
Message-ID: <544393.rc3820800655@nixpkgs.nixlore.dev>
In-Reply-To: <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3820800655
X-GitHub-Login: neobrain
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

Since the description explicitly says not to leave this empty, wouldn't it make more sense to drop the default and make providing a value required?
