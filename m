From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.94.2 -> 1.96.2
Date: Wed, 18 Mar 2026 19:23:37 +0000
Message-ID: <501105.c4085053424@nixpkgs.nixlore.dev>
In-Reply-To: <501105@nixpkgs.nixlore.dev>
References: <501105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501105#issuecomment-4085053424
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Appreciate anyone on macOS giving this a spin.

I observe a build error on darwin:

```
❯ nix log /nix/store/5wqhj0m2hw6zp5xydm9m2i2bjsdhsphh-tailscale-gitops-pusher-1.96.2-go-modules.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6yr5y402izqrpg57p5nx19x22rgap1nj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
go: go.mod requires go >= 1.26.1 (running go 1.25.7; GOTOOLCHAIN=local)
```
