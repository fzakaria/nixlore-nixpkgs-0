From: "Sped0n" <Sped0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diun: fix build by using Go 1.26, allow local networking for Darwin tests
Date: Thu, 12 Nov 2026 11:53:25 +0000
Message-ID: <586543.c6822865780@nixpkgs.nixlore.dev>
In-Reply-To: <586543@nixpkgs.nixlore.dev>
References: <586543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586543#issuecomment-6822865780
X-GitHub-Login: Sped0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~/.cache/nixpkgs-review/pr-586543-1/logs
❯ cat diun-aarch64-darwin.log
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/h22pzy7ys7n1815qwdv4mcz6i55yp65w-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd
Building subPackage ./internal/app
Building subPackage ./internal/config
Building subPackage ./internal/db
Building subPackage ./internal/grpc
Building subPackage ./internal/grpc/logger
Building subPackage ./internal/httputil
Building subPackage ./internal/logging
Building subPackage ./internal/matcher
Building subPackage ./internal/metrics
Building subPackage ./internal/model
Building subPackage ./internal/msg
Building subPackage ./internal/notif
Building subPackage ./internal/notif/amqp
Building subPackage ./internal/notif/apprise
Building subPackage ./internal/notif/discord
Building subPackage ./internal/notif/elasticsearch
Building subPackage ./internal/notif/gotify
Building subPackage ./internal/notif/mail
Building subPackage ./internal/notif/matrix
Building subPackage ./internal/notif/mqtt
Building subPackage ./internal/notif/notifier
Building subPackage ./internal/notif/ntfy
Building subPackage ./internal/notif/pushover
Building subPackage ./internal/notif/rocketchat
Building subPackage ./internal/notif/script
Building subPackage ./internal/notif/signalrest
Building subPackage ./internal/notif/slack
Building subPackage ./internal/notif/teams
Building subPackage ./internal/notif/telegram
Building subPackage ./internal/notif/webhook
Building subPackage ./internal/provider
Building subPackage ./internal/provider/containerd
Building subPackage ./internal/provider/docker
Building subPackage ./internal/provider/dockerfile
Building subPackage ./internal/provider/file
Building subPackage ./internal/provider/kubernetes
Building subPackage ./internal/provider/nomad
Building subPackage ./internal/provider/swarm
Building subPackage ./internal/secret
Building subPackage ./pb
Building subPackage ./pkg/containerd
Building subPackage ./pkg/docker
Building subPackage ./pkg/dockerfile
Building subPackage ./pkg/k8s
Building subPackage ./pkg/registry
buildPhase completed in 58 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok      github.com/crazy-max/diun/v4/cmd        0.552s
ok      github.com/crazy-max/diun/v4/internal/app       0.805s
ok      github.com/crazy-max/diun/v4/internal/config    0.418s
ok      github.com/crazy-max/diun/v4/internal/db        0.584s
ok      github.com/crazy-max/diun/v4/internal/grpc      0.776s
ok      github.com/crazy-max/diun/v4/internal/httputil  0.384s
ok      github.com/crazy-max/diun/v4/internal/logging   0.336s
ok      github.com/crazy-max/diun/v4/internal/matcher   0.322s
ok      github.com/crazy-max/diun/v4/internal/metrics   0.396s
ok      github.com/crazy-max/diun/v4/internal/msg       0.371s
ok      github.com/crazy-max/diun/v4/internal/notif     0.409s
ok      github.com/crazy-max/diun/v4/internal/notif/apprise     0.369s
ok      github.com/crazy-max/diun/v4/internal/notif/discord     0.372s
ok      github.com/crazy-max/diun/v4/internal/notif/elasticsearch       0.372s
ok      github.com/crazy-max/diun/v4/internal/notif/gotify      0.371s
ok      github.com/crazy-max/diun/v4/internal/notif/mail        0.396s
ok      github.com/crazy-max/diun/v4/internal/notif/matrix      0.399s
ok      github.com/crazy-max/diun/v4/internal/notif/mqtt        0.378s
ok      github.com/crazy-max/diun/v4/internal/notif/ntfy        0.369s
ok      github.com/crazy-max/diun/v4/internal/notif/rocketchat  0.371s
ok      github.com/crazy-max/diun/v4/internal/notif/script      0.394s
ok      github.com/crazy-max/diun/v4/internal/notif/signalrest  0.370s
ok      github.com/crazy-max/diun/v4/internal/notif/slack       0.369s
ok      github.com/crazy-max/diun/v4/internal/notif/teams       0.371s
ok      github.com/crazy-max/diun/v4/internal/notif/telegram    0.392s
ok      github.com/crazy-max/diun/v4/internal/notif/webhook     0.380s
ok      github.com/crazy-max/diun/v4/internal/provider  0.334s
ok      github.com/crazy-max/diun/v4/internal/provider/containerd       0.390s
ok      github.com/crazy-max/diun/v4/internal/provider/docker   0.328s
ok      github.com/crazy-max/diun/v4/internal/provider/dockerfile       0.386s
ok      github.com/crazy-max/diun/v4/internal/provider/file     0.328s
ok      github.com/crazy-max/diun/v4/internal/provider/kubernetes       0.490s
ok      github.com/crazy-max/diun/v4/internal/provider/nomad    0.354s
ok      github.com/crazy-max/diun/v4/internal/provider/swarm    0.332s
ok      github.com/crazy-max/diun/v4/internal/secret    0.333s
ok      github.com/crazy-max/diun/v4/pkg/containerd     0.373s
ok      github.com/crazy-max/diun/v4/pkg/docker 0.336s
ok      github.com/crazy-max/diun/v4/pkg/dockerfile     0.350s
ok      github.com/crazy-max/diun/v4/pkg/k8s    0.490s
ok      github.com/crazy-max/diun/v4/pkg/registry       0.390s
checkPhase completed in 58 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix/builds/nix-87016-2789183488/ in /nix/store/sqw3ag7ki46kyw6jiqw2ap7cfiyzki3w-diun-4.33.1...
patching script interpreter paths in /nix/store/sqw3ag7ki46kyw6jiqw2ap7cfiyzki3w-diun-4.33.1
stripping (with command strip and flags -S) in /nix/store/sqw3ag7ki46kyw6jiqw2ap7cfiyzki3w-diun-4.33.1/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Successfully managed to find version 4.33.1 in the output of the command /nix/store/sqw3ag7ki46kyw6jiqw2ap7cfiyzki3w-diun-4.33.1/bin/diun --version
4.33.1
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
```

@sheeeng PTAL
