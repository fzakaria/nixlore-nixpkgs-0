From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 25 Jun 2026 17:12:48 +0000
Message-ID: <535319.rc3476259423@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3476043145@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3476043145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3476259423
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -324,156 +422,47 @@ in
> [...]
> -                tokenFile = lib.mkOption {
> +                enrollKeyFile = lib.mkOption {
>                    type = lib.types.nullOr lib.types.path;
>                    example = "/run/crowdsec/console_token.yaml";
>                    description = ''
>                      The Console Token file to use.
> +
> +                    Normally you would do `cscli enroll <token>`, but you can put the token in a file instead and pass the path of that  file to this option.

I'm not seeing a double space :eyes: (also I this description has been reformatted in a later commit, so I think we can close this? :eyes: )
