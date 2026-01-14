From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: fix build for riscv64
Date: Wed, 14 Jan 2026 06:46:04 +0000
Message-ID: <460890.c3748049106@nixpkgs.nixlore.dev>
In-Reply-To: <460890@nixpkgs.nixlore.dev>
References: <460890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460890#issuecomment-3748049106
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I ask if you could maintain this patch, as it can no longer be applied since the orjson upgraded to 3.11.4? (https://github.com/NixOS/nixpkgs/commit/502fa133fe563c8bb44ca834ed8178d008582741)

```
building '/nix/store/r07chvz018f81qx73x0k36l2q1vinbmh-python3.13-orjson-3.11.4-aarch64-unknown-linux-gnu.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/f8pzv7aqra1vzw9kaq3knciajqxqa8l9-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/test/util.py"
Running phase: patchPhase
applying patch /nix/store/98hl8nj6rnch4ccamn5mdxna11i94s2d-cross-arch-compat.patch
patching file build.rs
Hunk #1 succeeded at 45 with fuzz 2 (offset 7 lines).
Hunk #2 FAILED at 54.
1 out of 2 hunks FAILED -- saving rejects to file build.rs.rej
```
