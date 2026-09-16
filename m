From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: add passwordlessSyncUsers option
Date: Wed, 16 Sep 2026 21:33:11 +0000
Message-ID: <563958.rc4030988169@nixpkgs.nixlore.dev>
In-Reply-To: <563958.patch.79b249f68671@nixpkgs.nixlore.dev>
References: <563958@nixpkgs.nixlore.dev> <563958.patch.79b249f68671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563958#discussion_r4030988169
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -38,6 +40,18 @@ in
> [...]
> +    passwordlessSyncUsers = mkOption {
> +      type = listOf str;
> +      default = [ ];
> +      description = ''
> +        Local users allowed to apply the constrained appearance-only sync through
> +        Polkit without authentication. The constrained sync operation never accepts
> +        session command configuration. Leave empty to require administrator
> +        authentication for every sync; that workflow remains fully supported.

*remains* here only reads fine in the context of this change, but I think it would cause some confusion on the search/man page.

```suggestion
        authentication for every sync.
```
