From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: prevent Man from opening in some cases
Date: Wed, 08 Jul 2026 18:17:05 +0000
Message-ID: <539282.r4656851669@nixpkgs.nixlore.dev>
In-Reply-To: <539282@nixpkgs.nixlore.dev>
References: <539282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539282#pullrequestreview-4656851669
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please retarget to `staging-nixos` and fix the formatting changes:

```
error: Cannot build '/nix/store/ppsyy2m5vhgjq8fdccwr5dyph3ilsa1h-nixos-rebuild-ng-linters.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/yjwhxyki5yk4f9qn7d68cp1jg24yiz1b-nixos-rebuild-ng-linters
       Last 8 log lines:
       > /nix/store/anmjjgzy82acw5an8hp44np8pqw78hsk-src /build
       > ## run mypy
       > Success: no issues found in 20 source files(B
       > ## run ruff
       > All checks passed!
       > ## run ruff format
       > Would reformat: nixos_rebuild/__init__.py
       > 1 file would be reformatted, 19 files already formatted
       For full logs, run:
         nix log /nix/store/ppsyy2m5vhgjq8fdccwr5dyph3ilsa1h-nixos-rebuild-ng-linters.drv
error: build of '/nix/store/023v9wb0p5fq01g88hpvkh1rpcv2b36x-vm-test-run-nixos-rebuild-target-host.drv', '/nix/store/ppsyy2m5vhgjq8fdccwr5dyph3ilsa1h-nixos-rebuild-ng-linters.drv' failed
```
