From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Sat, 25 Jul 2026 07:47:30 +0000
Message-ID: <518860.rc3649823339@nixpkgs.nixlore.dev>
In-Reply-To: <518860.rc3648887158@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.rc3648887158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3649823339
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
> @@ -1,3 +1,9 @@
> +# Non-module arguments
> +# These are separate from the module arguments to avoid implicit dependencies.
> +# This makes service modules self-contained, allowing mixing of Nixpkgs versions.
> +{ pkgs }:

thanks - i filed a fix based on `UnsetEnvironment` now at #545521.
