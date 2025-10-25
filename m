From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Sat, 25 Oct 2025 10:42:07 +0000
Message-ID: <437667.rc2462713367@nixpkgs.nixlore.dev>
In-Reply-To: <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2462713367
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -185,6 +201,7 @@ let
>          default = "/run/anubis/${instanceName name}.sock";
>          description = ''
>            The address that Anubis listens to. See Go's [`net.Listen`](https://pkg.go.dev/net#Listen) for syntax.
> +          Use the prefix /run/anubis/<instance name> when configured multiple instances.

configur**ing**.
