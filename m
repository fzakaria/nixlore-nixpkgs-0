From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 25 Jun 2026 17:11:22 +0000
Message-ID: <535319.rc3476250273@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3476058791@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3476058791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3476250273
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -480,17 +681,18 @@ in
> [...]
> -      patternsDir = pkgs.buildPackages.symlinkJoin {
> -        name = "crowdsec-patterns";
> -        paths = [
> -          cfg.settings.patterns
> -          "${lib.attrsets.getOutput "out" cfg.package}/share/crowdsec/config/patterns/"
> -        ];
> -      };
> +      # configFile = yaml.generate "crowdsec.yaml" cfg.settings.general;

(this has been removed in a later commit, so I think it's fine to close this?)
