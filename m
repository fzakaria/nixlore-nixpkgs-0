From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvox: init at 8.26.2
Date: Mon, 11 May 2026 02:56:27 +0000
Message-ID: <496295.c4417225447@nixpkgs.nixlore.dev>
In-Reply-To: <496295@nixpkgs.nixlore.dev>
References: <496295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496295#issuecomment-4417225447
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
> error: Cannot build '/nix/store/lhnhvch3d2c5lw10ix1lrhxy008rc00v-nixpkgs-vet.drv'.
>        Reason: builder failed with exit code 1.
>        Output paths:
>          /nix/store/l1k6abb0pasrgyl52csw1xyx6r1aky0w-nixpkgs-vet
>        Last 7 log lines:
>        > - Attribute `pkgs.openvox` is a new package with `strictDeps` unset or set to `false`.
>        >   Please enable `strictDeps = true;` in pkgs/by-name/op/openvox/package.nix.
>        >  (NPV-164)
>        > - Attribute `pkgs.openvox` is a new package with `__structuredAttrs` unset or set to `false`.
>        >   Please enable `__structuredAttrs = true;` in pkgs/by-name/op/openvox/package.nix.
>        >  (NPV-166)
>        > This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
>        For full logs, run:
>          nix log /nix/store/lhnhvch3d2c5lw10ix1lrhxy008rc00v-nixpkgs-vet.drv
> To run locally: ./ci/nixpkgs-vet.sh master https://github.com/NixOS/nixpkgs.git

AFAIK I can't set these because i'm using bundlerApp, but maybe I'm missing something?
