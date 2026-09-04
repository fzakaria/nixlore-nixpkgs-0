From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modular-services: reload/restart on `configData` change
Date: Fri, 04 Sep 2026 17:20:15 +0000
Message-ID: <518717.rc3936379546@nixpkgs.nixlore.dev>
In-Reply-To: <518717.patch.f0d89fefb628@nixpkgs.nixlore.dev>
References: <518717@nixpkgs.nixlore.dev> <518717.patch.f0d89fefb628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518717#discussion_r3936379546
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/config-data-item.nix b/lib/services/config-data-item.nix
> @@ -51,6 +51,16 @@ in
>        type = types.path;
>        description = "Path of the source file.";
>      };
> +
> +    applyChanges = mkOption {

use e.g. `reloadOnChange`?
