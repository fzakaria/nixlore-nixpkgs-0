From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Sun, 27 Jul 2025 07:29:23 +0000
Message-ID: <428674.rc2233828326@nixpkgs.nixlore.dev>
In-Reply-To: <428674.patch.5973dd62eb11@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev> <428674.patch.5973dd62eb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#discussion_r2233828326
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/opengist.nix b/nixos/modules/services/development/opengist.nix
> @@ -0,0 +1,194 @@
> [...]
> +              description = "The host on which the HTTP server should bind.";
> +              type = lib.types.str;
> +              example = "0.0.0.0";
> +            };
> +            "http.port" = lib.mkOption {
> +              default = 6157;
> +              description = "The port on which the HTTP server should listen.";
> +              type = lib.types.int;

```suggestion
              type = lib.types.port;
```
