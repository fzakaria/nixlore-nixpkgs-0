From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Wed, 15 Apr 2026 10:42:52 +0000
Message-ID: <508844.rc3085830082@nixpkgs.nixlore.dev>
In-Reply-To: <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3085830082
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,447 @@
> [...]
> +        };
> +        environment.systemPackages = [ manage ];
> +        systemd.tmpfiles.rules = (
> +          map (dir: "d ${dir} 0755 inventree inventree") [
> +            "${cfg.dataDir}"
> +            "${cfg.dataDir}/config"
> +            "${cfg.dataDir}/data"
> +            "${cfg.dataDir}/data/static_root"

```suggestion
```
