From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qui: init service
Date: Wed, 07 Jan 2026 14:48:33 +0000
Message-ID: <472934.rc2668762134@nixpkgs.nixlore.dev>
In-Reply-To: <472934.patch.f0f48f018dc4@nixpkgs.nixlore.dev>
References: <472934@nixpkgs.nixlore.dev> <472934.patch.f0f48f018dc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472934#discussion_r2668762134
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -0,0 +1,191 @@
> [...]
> +        example = "torrents";
> +        description = "Group to run qui as.";
> +      };
> +
> +      openFirewall = mkOption {
> +        type = bool;
> +        default = false;
> +        description = "Open ports in the firewall for qui.";

```suggestion
        description = "Whether or not to open ports in the firewall for qui.";
```
