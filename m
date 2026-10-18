From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/vouch-proxy: init
Date: Sun, 18 Oct 2026 20:18:21 +0000
Message-ID: <536095.rc4308573136@nixpkgs.nixlore.dev>
In-Reply-To: <536095.r5564763964@nixpkgs.nixlore.dev>
References: <536095@nixpkgs.nixlore.dev> <536095.r5564763964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536095#discussion_r4308573136
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vouch-proxy.nix b/nixos/modules/services/security/vouch-proxy.nix
> @@ -0,0 +1,284 @@
> [...]
> +            domain = lib.mkOption {
> +              type = lib.types.str;
> +              description = ''
> +                The domain of the nginx.virtualHost this client is running under. This should match the corresponding attribute name in `services.nginx.virtualHost.<name>`.
> +              '';
> +            };
> +            environmentFile = lib.mkOption {
> +              type = lib.types.nullOr lib.types.str;

```suggestion
              type = lib.types.nullOr lib.types.path;
```
