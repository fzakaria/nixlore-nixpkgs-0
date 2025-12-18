From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Thu, 18 Dec 2025 16:05:16 +0000
Message-ID: <471934.rc2631677141@nixpkgs.nixlore.dev>
In-Reply-To: <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2631677141
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/peerbanhelper.nix b/nixos/tests/peerbanhelper.nix
> @@ -0,0 +1,29 @@
> +{ lib, pkgs, ... }:
> +
> +{
> +  name = "peerbanhelper";
> +
> +  nodes.machine =
> +    { pkgs, ... }:

The parameter `pkgs` is already provided in the top-level function arguments at line 1, making the redeclaration at line 7 redundant. Remove the `pkgs` parameter from the `nodes.machine` function signature.
```suggestion
    { ... }:
```
