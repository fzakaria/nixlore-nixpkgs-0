From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: 0-unstable-2025-06-25 -> 2025-09-27
Date: Mon, 30 Nov 2026 17:49:57 +0000
Message-ID: <584981.c7286912075@nixpkgs.nixlore.dev>
In-Reply-To: <584981@nixpkgs.nixlore.dev>
References: <584981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584981#issuecomment-7286912075
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
- pkgs/by-name/ft/fteqw: File fteqcc.nix at line 9 contains the path expression "./generic.nix" which cannot be resolved: No such file or directory (os error 2). (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-124)
- pkgs/by-name/ft/fteqw: File fteqw-dedicated.nix at line 10 contains the path expression "./generic.nix" which cannot be resolved: No such file or directory (os error 2). (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-124)
This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
error: Cannot build '/nix/store/i7v2a1y941xw3qaf16i608wh0abgaq0s-nixpkgs-vet.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5j03rxnwp4sr0iy9whn5lrv6rlm3l72h-nixpkgs-vet
       Last 3 log lines:
       > - pkgs/by-name/ft/fteqw: File fteqcc.nix at line 9 contains the path expression "./generic.nix" which cannot be resolved: No such file or directory (os error 2). (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-124)
       > - pkgs/by-name/ft/fteqw: File fteqw-dedicated.nix at line 10 contains the path expression "./generic.nix" which cannot be resolved: No such file or directory (os error 2). (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-124)
       > This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
       For full logs, run:
         nix log /nix/store/i7v2a1y941xw3qaf16i608wh0abgaq0s-nixpkgs-vet.drv
To run locally: ./ci/nixpkgs-vet.sh master https://github.com/NixOS/nixpkgs.git
If you're having trouble, ping @NixOS/nixpkgs-vet
Error: Process completed with exit code 1.
```
