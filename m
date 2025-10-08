From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trackpoint: add missing settings and update descriptions
Date: Wed, 08 Oct 2025 12:24:53 +0000
Message-ID: <440539.rc2413684779@nixpkgs.nixlore.dev>
In-Reply-To: <440539.patch.a28041998dae@nixpkgs.nixlore.dev>
References: <440539@nixpkgs.nixlore.dev> <440539.patch.a28041998dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440539#discussion_r2413684779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/trackpoint.nix b/nixos/modules/tasks/trackpoint.nix
> @@ -1,14 +1,14 @@
> [...]
> +  config,
> +  lib,
> +  ...
> +}:
>  with lib;
> -
>  {
>    ###### interface

While we refactor, we could also remove with lib and that legacy comment
