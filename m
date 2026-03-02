From: "paulmiro" <paulmiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyseerr: rename jellyseerr to seerr
Date: Mon, 02 Mar 2026 09:54:31 +0000
Message-ID: <450093.rc2871480678@nixpkgs.nixlore.dev>
In-Reply-To: <450093.patch.117da18dafc0@nixpkgs.nixlore.dev>
References: <450093@nixpkgs.nixlore.dev> <450093.patch.117da18dafc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450093#discussion_r2871480678
X-GitHub-Login: paulmiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
> @@ -5,37 +5,37 @@
> [...]
> -      description = "The port which the Jellyseerr web UI should listen to.";
> +      description = ''The port which the Seerr web UI should listen to.'';
>      };
>  
>      configDir = lib.mkOption {
>        type = lib.types.path;
> -      default = "/var/lib/jellyseerr/config";
> +      default = "/var/lib/seerr/config";

While you already changing this path, it might be a good oportunity to fix #372423

```suggestion
      default = "/var/lib/seerr";
```
