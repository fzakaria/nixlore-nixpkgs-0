From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier-plugin-astro: init at 0.14.1
Date: Tue, 17 Feb 2026 12:51:40 +0000
Message-ID: <478434.c3914542195@nixpkgs.nixlore.dev>
In-Reply-To: <478434@nixpkgs.nixlore.dev>
References: <478434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478434#issuecomment-3914542195
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478434`
Commit: `03290a276a971085a6d652e2a4af8df322c079ec`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- prettier-plugin-astro
```nix
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/q8pvscpk96achsk4n462v63qji19khqv-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
/nix/var/nix/builds/nix-283256-2709684790 /nix/var/nix/builds/nix-283256-2709684790/source
/nix/var/nix/builds/nix-283256-2709684790/source
 WARN  using --force I sure hope you know what you are doing
 WARN  Ignoring not compatible lockfile at /nix/var/nix/builds/nix-283256-2709684790/source/pnpm-lock.yaml
 ERR_PNPM_NO_LOCKFILE  Cannot install with "frozen-lockfile" because pnpm-lock.yaml is absent

Note that in CI environments this setting is true by default. If you still need to run install in such cases, use "pnpm install --no-frozen-lockfile"
```
