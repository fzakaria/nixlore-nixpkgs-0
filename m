From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Wed, 20 May 2026 09:15:43 +0000
Message-ID: <444673.c4496614390@nixpkgs.nixlore.dev>
In-Reply-To: <444673@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673#issuecomment-4496614390
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My error log:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xmqlwzizf9ri0wlij3vk73gaw2kf13bc-source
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

ERROR: No lock file!

package-lock.json or npm-shrinkwrap.json is required to make sure
that npmDepsHash doesn't change when packages are updated on npm.

Hint: You can copy a vendored package-lock.json file via postPatch.
```
