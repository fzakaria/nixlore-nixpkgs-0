From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/forgejo: remove gitea-actions-runner compatibility test
Date: Fri, 16 Oct 2026 12:51:28 +0000
Message-ID: <574596.rc4294836596@nixpkgs.nixlore.dev>
In-Reply-To: <574596.rc4288381528@nixpkgs.nixlore.dev>
References: <574596@nixpkgs.nixlore.dev> <574596.rc4288381528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574596#discussion_r4294836596
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -193,6 +193,13 @@ in
>        }
>      ];
>  
> +    warnings = lib.optionals (lib.getName cfg.package == "forgejo-runner") [

> The module change is a runtime breaking change. So anybody who upgrades past #559010 which was merged over a month ago, already ran into things failing at runtime.

This is not true. #559010 was opened over a month ago, but was only merged 3 days ago.
