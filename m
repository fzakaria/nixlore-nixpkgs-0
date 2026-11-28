From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/oauth2-proxy-multi: init
Date: Sat, 28 Nov 2026 08:16:57 +0000
Message-ID: <576051.rc4726161040@nixpkgs.nixlore.dev>
In-Reply-To: <576051.rc4725616412@nixpkgs.nixlore.dev>
References: <576051@nixpkgs.nixlore.dev> <576051.rc4725616412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576051#discussion_r4726161040
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2-proxy-multi.nix b/nixos/modules/services/security/oauth2-proxy-multi.nix
> @@ -0,0 +1,417 @@
> [...]
> +                    clientConfig.settings.cookie_domains;
> +              }
> +            )
> +          }";
> +          Restart = "always";
> +          RestartSec = 5;
> +          StartLimitBurst = 3;
> +          StateDirectory = "oauth2-proxy-${client}";

You're right, that's not needed. I think it's a leftover from debugging at some point.
