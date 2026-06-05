From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Fri, 05 Jun 2026 14:13:24 +0000
Message-ID: <527809.c4632512902@nixpkgs.nixlore.dev>
In-Reply-To: <527809@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#issuecomment-4632512902
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/3aphdz8zv9i3ax6nc09hdxgj1a055y00-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
warning: 14 out of 1996 packages (0.7%) are missing 'resolved' URLs and will not be cached.
warning: Packages without 'resolved' URLs:
warning:   - @super-productivity/plugin-dev
warning:   - @super-productivity/super-sync-server
warning:   - @super-productivity/vite-plugin
warning:   - @sp/shared-schema
warning:   - packages/sync-providers
warning:   - packages/vite-plugin
warning:   - packages/plugin-api
warning:   - packages/plugin-dev
warning:   - @super-productivity/plugin-api
warning:   - @sp/sync-core
warning:   ... and 4 more
Error: Permission denied (os error 13)
```

hmm
