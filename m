From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Tue, 02 Dec 2025 18:17:39 +0000
Message-ID: <451977.rc2582327181@nixpkgs.nixlore.dev>
In-Reply-To: <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev> <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#discussion_r2582327181
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-kiosk.nix b/nixos/modules/services/web-apps/immich-kiosk.nix
> @@ -0,0 +1,165 @@
> [...]
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.services.immich-kiosk;
> +  format = pkgs.formats.yaml { };

... though you'll have to use
```suggestion
  format = pkgs.formats.json { };
```
for that.
