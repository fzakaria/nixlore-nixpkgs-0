From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.orjson: 3.12.0 -> 3.13.0
Date: Tue, 10 Nov 2026 21:31:11 +0000
Message-ID: <586382.rc4530783140@nixpkgs.nixlore.dev>
In-Reply-To: <586382.patch.3fb67eaa3378@nixpkgs.nixlore.dev>
References: <586382@nixpkgs.nixlore.dev> <586382.patch.3fb67eaa3378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586382#discussion_r4530783140
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix

```
% nix-build . -A pkgsCross.riscv64.python3Packages.orjson
this derivation will be built:
  /nix/store/1x17k9a37ngbjqsx7cvm4aywylbw138q-python3.14-orjson-3.13.0-riscv64-unknown-linux-gnu.drv
building '/nix/store/1x17k9a37ngbjqsx7cvm4aywylbw138q-python3.14-orjson-3.13.0-riscv64-unknown-linux-gnu.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/4d6m56s0nn64m5lr4xhwgpn8c9avngz5-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/test/util.py"
Running phase: patchPhase
applying patch /nix/store/0xmdrw89qqxg677705z47bgbxlmjvz10-cross-arch-compat.patch
patching file build.rs
Hunk #1 FAILED at 11.
Hunk #2 succeeded at 57 with fuzz 2 (offset 6 lines).
1 out of 2 hunks FAILED -- saving rejects to file build.rs.rej
```
