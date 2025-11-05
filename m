From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] victoriametrics: 1.128.0 -> 1.129.1
Date: Wed, 05 Nov 2025 16:49:37 +0000
Message-ID: <458577.c3492281377@nixpkgs.nixlore.dev>
In-Reply-To: <458577@nixpkgs.nixlore.dev>
References: <458577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458577#issuecomment-3492281377
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458577`
Commit: `551a9ce0e9088b72b9fa127cb78c473541f3f76a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- victoriametrics

  :white_check_mark: 1 package built:

- vmagent

---

Error logs: `x86_64-linux`

victoriametrics
<pre>@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./app/victoria-metrics
Building subPackage ./app/vminsert
Building subPackage ./app/vmselect
Building subPackage ./app/vmstorage
Building subPackage ./app/vmui
no Go files in /build/source/app/vmui
Building subPackage ./app/vmagent
Building subPackage ./app/vmalert
# github.com/VictoriaMetrics/VictoriaMetrics/app/vmalert/remotewrite
app/vmalert/remotewrite/client.go:177:7: c.wg.Go undefined (type "sync".WaitGroup has no field or method Go)
# github.com/VictoriaMetrics/VictoriaMetrics/app/vmalert/notifier
app/vmalert/notifier/config_watcher.go:96:8: cw.wg.Go undefined (type "sync".WaitGroup has no field or method Go)
app/vmalert/notifier/init.go:308:6: wg.Go undefined (type "sync".WaitGroup has no field or method Go)</pre>
