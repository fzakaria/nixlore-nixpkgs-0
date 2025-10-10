From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Fri, 10 Oct 2025 06:09:14 +0000
Message-ID: <440513.rc2418593682@nixpkgs.nixlore.dev>
In-Reply-To: <440513.rc2418285662@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.rc2418285662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2418593682
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/gunicorn/instance-options.nix b/nixos/modules/services/web-servers/gunicorn/instance-options.nix
> @@ -0,0 +1,114 @@
> [...]
> +      '';
> +    };
> +
> +    process.extraArgs = lib.mkOption {
> +      type = lib.types.attrsOf lib.types.str;
> +      default = { };
> +      description = "Extra command line arguments to pass to gunicorn.";
> +    };

nvm this for a moment, I'm working on a patchset that includes this change, will post later
