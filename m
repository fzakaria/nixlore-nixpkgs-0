From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mesh-llm: init module
Date: Fri, 20 Nov 2026 10:30:40 +0000
Message-ID: <581183.rc4641344473@nixpkgs.nixlore.dev>
In-Reply-To: <581183.rc4637995026@nixpkgs.nixlore.dev>
References: <581183@nixpkgs.nixlore.dev> <581183.rc4637995026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581183#discussion_r4641344473
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mesh-llm.nix b/nixos/modules/services/misc/mesh-llm.nix
> @@ -0,0 +1,230 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  utils,

It's defined in nixos/modules/misc/extra-arguments.nix. About 70 modules use utils.escapeSystemdExecArgs
