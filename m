From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Tue, 07 Apr 2026 22:35:00 +0000
Message-ID: <501051.rc3048226373@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3037090347@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3037090347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3048226373
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/yamtrack.nix b/nixos/modules/services/web-apps/yamtrack.nix
> @@ -0,0 +1,133 @@
> [...]
> +        See the [documentation](https://github.com/FuzzyGrim/Yamtrack/wiki/Environment-Variables)
> +        for available options.
> +      '';
> +      default = { };
> +    };
> +    port = mkOption {
> +      type = types.port;
> +      description = "TODO";

Yeah, I missed that. Sorry. Thanks for taking the time to look over this PR.
