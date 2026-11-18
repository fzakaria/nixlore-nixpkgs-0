From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS/mosh: add timeout configuration
Date: Wed, 18 Nov 2026 15:08:00 +0000
Message-ID: <515070.rc4616141792@nixpkgs.nixlore.dev>
In-Reply-To: <515070.patch.e1da057f3698@nixpkgs.nixlore.dev>
References: <515070@nixpkgs.nixlore.dev> <515070.patch.e1da057f3698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515070#discussion_r4616141792
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mosh.nix b/nixos/modules/programs/mosh.nix
> @@ -27,6 +27,38 @@ in
> [...]
> +        set, a user or administrator can issue
> +
> +            $ pkill -SIGUSR1 mosh-server
> +
> +        to kill disconnected sessions without killing connected login sessions.
> +      '';
> +      default = null;
> +      type = lib.types.nullOr lib.types.numbers.positive;

```suggestion
      type = lib.types.nullOr lib.types.ints.positive;
```
