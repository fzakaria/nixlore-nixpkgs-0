From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Wed, 10 Jun 2026 21:14:55 +0000
Message-ID: <527621.rc3391556710@nixpkgs.nixlore.dev>
In-Reply-To: <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3391556710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,434 @@
> [...]
> +                  freeformType = format.type;
> +                  options = {
> +                    id = mkOption {
> +                      type = types.nullOr types.str;
> +                      example = "01H8PKNWKKRPCBW4YGH1RWV279";
> +                      default = null;
> +                      description = ''
> +                        Unique id for the provider, must be a ULID, and can be generated using online tools like https://www.ulidtools.com

```suggestion
                        Unique id for the provider, must be a ULID, and can be generated using online tools like <https://www.ulidtools.com>.
```
