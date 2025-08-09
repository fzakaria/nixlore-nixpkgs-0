From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add WorkingDirectory
Date: Sat, 09 Aug 2025 09:47:38 +0000
Message-ID: <432214.rc2264636358@nixpkgs.nixlore.dev>
In-Reply-To: <432214.patch.f26c52e8cf78@nixpkgs.nixlore.dev>
References: <432214@nixpkgs.nixlore.dev> <432214.patch.f26c52e8cf78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432214#discussion_r2264636358
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -95,6 +95,14 @@ in
>        '';
>      };
>  
> +    workDir = mkOption {
> +      default = "/var/lib/traefik";

```suggestion
      default = cfg.dataDir;
      defaultText = "config.services.traefik.dataDir";
```
