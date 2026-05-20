From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro: move to pkgs/by-name
Date: Wed, 20 May 2026 16:21:38 +0000
Message-ID: <522287.rc3275496192@nixpkgs.nixlore.dev>
In-Reply-To: <522287.patch.0f4053d3a873@nixpkgs.nixlore.dev>
References: <522287@nixpkgs.nixlore.dev> <522287.patch.0f4053d3a873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522287#discussion_r3275496192
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretroPackages/package.nix b/pkgs/by-name/li/libretroPackages/package.nix

This dummy package is to pass the following `nixpkgs-vet` validation:

```
[9](https://github.com/NixOS/nixpkgs/actions/runs/26174270927/job/77000492470#step:6:190)
This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
error: Cannot build '/nix/store/q99rgl4p7p3i18a5zqqhiw1g292wwnqv-nixpkgs-vet.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/jbsrg18jbp30mz29g3m8nmmn2460b28n-nixpkgs-vet
       Last 2 log lines:
       > - pkgs.libretroPackages: This attribute defined by pkgs/by-name/li/libretroPackages/package.nix is not a derivation (NPV-101)
       > This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
       For full logs, run:
         nix log /nix/store/q99rgl4p7p3i18a5zqqhiw1g292wwnqv-nixpkgs-vet.drv
To run locally: ./ci/nixpkgs-vet.sh master https://github.com/NixOS/nixpkgs.git
If you're having trouble, ping @NixOS/nixpkgs-vet
```

Not sure if this is something that we should do or not, pinging @NixOS/nixpkgs-vet for their opinion here.
