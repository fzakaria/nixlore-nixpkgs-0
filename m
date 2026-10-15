From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/forgejo: remove gitea-actions-runner compatibility test
Date: Thu, 15 Oct 2026 21:31:50 +0000
Message-ID: <574596.rc4288493785@nixpkgs.nixlore.dev>
In-Reply-To: <574596.rc4288381528@nixpkgs.nixlore.dev>
References: <574596@nixpkgs.nixlore.dev> <574596.rc4288381528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574596#discussion_r4288493785
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -193,6 +193,13 @@ in
>        }
>      ];
>  
> +    warnings = lib.optionals (lib.getName cfg.package == "forgejo-runner") [

It's a good point, I've added the assertion and a changelog entry.
