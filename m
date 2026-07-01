From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam/u2f: add settings.{,cue_}prompt option
Date: Wed, 01 Jul 2026 07:25:31 +0000
Message-ID: <536265.rc3504002437@nixpkgs.nixlore.dev>
In-Reply-To: <536265.patch.ec51ed1449cc@nixpkgs.nixlore.dev>
References: <536265@nixpkgs.nixlore.dev> <536265.patch.ec51ed1449cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536265#discussion_r3504002437
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2250,6 +2250,30 @@ in
> [...]
>  
> +            prompt = lib.mkOption {
> +              default = null;
> +              type = with lib.types; nullOr str;
> +              description = ''
> +                Set individual prompt message for interactive mode.
> +                By setting this option, you can set a message to be shown shown by the
> +                {option}`security.pam.u2f.interactive` option.

```suggestion
                {option}`security.pam.u2f.settings.interactive` option.
```
