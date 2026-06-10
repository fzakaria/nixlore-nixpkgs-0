From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Wed, 10 Jun 2026 21:15:32 +0000
Message-ID: <527621.rc3391559895@nixpkgs.nixlore.dev>
In-Reply-To: <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3391559895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,434 @@
> [...]
> +            '';
> +          };
> +
> +          passwords.minimum_complexity = mkOption {
> +            type = types.ints.unsigned;
> +            default = 3;
> +            description = ''
> +              Minimum complexity required for passwords, estimated by the zxcvbn algorithm. Must be between 0 and 4, default is 3. See https://github.com/dropbox/zxcvbn#usage for more information.

```suggestion
              Minimum complexity required for passwords, estimated by the zxcvbn algorithm.
              Must be between 0 and 4, default is 3. See <https://github.com/dropbox/zxcvbn#usage> for more information.
```
Can we change the type to an enum to enforce the restriction?
