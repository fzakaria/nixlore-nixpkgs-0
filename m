From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Sun, 27 Jul 2025 07:26:56 +0000
Message-ID: <428674.rc2233827587@nixpkgs.nixlore.dev>
In-Reply-To: <428674.patch.5973dd62eb11@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev> <428674.patch.5973dd62eb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#discussion_r2233827587
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/opengist.nix b/nixos/modules/services/development/opengist.nix
> @@ -0,0 +1,194 @@
> [...]
> +              type = lib.types.nullOr lib.types.str;
> +              example = "opengist.example.com";
> +            };
> +            "http.git-enabled" = lib.mkOption {
> +              default = false;
> +              description = "Enable or disable git operations (clone, pull, push) via HTTP.";
> +              type = lib.types.bool;
> +              example = true;

```suggestion
            "http.git-enabled" = lib.mkEnableOption "git operations (clone, pull, push) via HTTP";
```
