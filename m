From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.ollaya: init service
Date: Tue, 29 Sep 2026 22:16:39 +0000
Message-ID: <568048.rc4138897699@nixpkgs.nixlore.dev>
In-Reply-To: <568048.patch.92d499a9a892@nixpkgs.nixlore.dev>
References: <568048@nixpkgs.nixlore.dev> <568048.patch.92d499a9a892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568048#discussion_r4138897699
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollaya.nix b/nixos/modules/services/misc/ollaya.nix
> @@ -0,0 +1,228 @@
> [...]
> +    port = lib.mkOption {
> +      type = types.port;
> +      default = 11435;
> +      example = 11111;
> +      description = "Port on which the server listens.";
> +    };
> +
> +    environmentVariables = lib.mkOption {

could be renamed to `settings` (rfc-042 style)?
