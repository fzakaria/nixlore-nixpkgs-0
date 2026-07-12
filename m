From: "StealthBadger747" <StealthBadger747@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headplane: 0.6.3 -> 0.7.0, inherit headplane-agent from headplane, nixos/headplane: clean up deprecated options
Date: Sun, 12 Jul 2026 05:18:31 +0000
Message-ID: <538802.rc3565719558@nixpkgs.nixlore.dev>
In-Reply-To: <538802.rc3565703977@nixpkgs.nixlore.dev>
References: <538802@nixpkgs.nixlore.dev> <538802.rc3565703977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538802#discussion_r3565719558
X-GitHub-Login: StealthBadger747
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -236,21 +236,6 @@ in
> [...]
> -                        cache_ttl = mkOption {
> -                          type = types.nullOr types.int;
> -                          default = null;
> -                          description = ''
> -                            Deprecated cache TTL for the agent. This option is accepted
> -                            by Headplane 0.6.2 but has no effect.
> -                          '';
> -                        };

Used by:

https://github.com/tale/headplane/blob/v0.7.0/app/server/hp-agent.ts#L321-L325
https://github.com/tale/headplane/blob/17e7b3547838a45101266e80f46722542a65e9b0/app/server/hp-agent.ts#L88
