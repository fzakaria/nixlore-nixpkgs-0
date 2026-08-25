From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pufferpanel + pufferpanel: 2.6.9 -> 3.0.6
Date: Tue, 25 Aug 2026 23:42:43 +0000
Message-ID: <505351.rc3858455288@nixpkgs.nixlore.dev>
In-Reply-To: <505351.patch.73c0994f18bd@nixpkgs.nixlore.dev>
References: <505351@nixpkgs.nixlore.dev> <505351.patch.73c0994f18bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505351#discussion_r3858455288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -167,7 +167,7 @@ in
>          ProtectControlGroups = true;
>          ProtectKernelLogs = true;
>          ProtectKernelModules = true;
> -        ProtectKernelTunables = true;
> +        ProtectKernelTunables = false;

```suggestion
        ProtectKernelTunables = false; # needs access to /proc/kallsyms
```
