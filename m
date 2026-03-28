From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus: 6.22.0 -> 6.23.0, incus-lts: 6.0.6 -> 6.0.6-unstable-2026-03-27
Date: Sat, 28 Mar 2026 03:40:37 +0000
Message-ID: <504279.c4146633218@nixpkgs.nixlore.dev>
In-Reply-To: <504279@nixpkgs.nixlore.dev>
References: <504279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504279#issuecomment-4146633218
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504279 --additional-package incus.passthru.tests --additional-package incus-lts.passthru.tests`
Commit: `8dadac0d64de92a6782ea478df7a0e7e9e7ad8e1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- incus-lts.passthru.tests
- incus.passthru.tests

  :white_check_mark: 6 packages built:

- incus
- incus-lts
- incus-lts.agent_loader
- incus-lts.doc
- incus.agent_loader
- incus.doc

---
```
[nix-shell:~/.cache/nixpkgs-review/pr-504279]$ nix-store -l /nix/store/76vd2g8xwinmy96ncvj4cblg88lgn2h8-nixos-test-driver-incus-6.23.0-all.drv
Running type check (enable/disable: config.skipTypeCheck)
See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck
testScriptWithTypes:65: error: Name "Machine" is not defined  [name-defined]
    class IncusHost(Machine):
                    ^~~~~~~
Found 1 error in 1 file (checked 1 source file)

[nix-shell:~/.cache/nixpkgs-review/pr-504279]$ nix-store -l /nix/store/b87wdf35jyzwcp6fl0pbc4d9rjqvr5qz-nixos-test-driver-incus-lts-6.0.6-unstable-2026-03-27-all.drv
Running type check (enable/disable: config.skipTypeCheck)
See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck
testScriptWithTypes:65: error: Name "Machine" is not defined  [name-defined]
    class IncusHost(Machine):
                    ^~~~~~~
Found 1 error in 1 file (checked 1 source file)
```
