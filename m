From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 18.9.1 -> 18.9.2
Date: Wed, 11 Mar 2026 12:31:30 +0000
Message-ID: <498848.r3929278087@nixpkgs.nixlore.dev>
In-Reply-To: <498848@nixpkgs.nixlore.dev>
References: <498848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498848#pullrequestreview-3929278087
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

gitlab-container-registry doesn't build for me (when rebased on master at least)
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7g5dzf6i237gprdi2hjbdisqn09xwbyj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
Building subPackage ./cmd/internal/flake-tracker
Building subPackage ./cmd/internal/flake-tracker/report
Building subPackage ./cmd/internal/release-cli
Building subPackage ./cmd/internal/release-cli/client
Building subPackage ./cmd/internal/release-cli/cmd
Building subPackage ./cmd/internal/release-cli/slack
Building subPackage ./cmd/internal/release-cli/utils
Building subPackage ./cmd/registry
Building subPackage ./configuration
Building subPackage ./context
Building subPackage ./devvm/go/cmd/booter
main module (github.com/docker/distribution) does not contain package github.com/docker/distribution/devvm/go/cmd/booter
