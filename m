From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffda-network-setup-mode-send-request: init at 1.0.0
Date: Tue, 14 Oct 2025 00:09:53 +0000
Message-ID: <451763.c3399461664@nixpkgs.nixlore.dev>
In-Reply-To: <451763@nixpkgs.nixlore.dev>
References: <451763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451763#issuecomment-3399461664
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451763`
Commit: [`5f7e003e8c01ae32e1c1ccbf5fcd26f90cecbc8a`](https://github.com/NixOS/nixpkgs/commit/5f7e003e8c01ae32e1c1ccbf5fcd26f90cecbc8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f7e003e8c01ae32e1c1ccbf5fcd26f90cecbc8a..pull/451763/head))
Merge: [`6caf1d1dc83017a9a9efeabc283f0621fe7ffd99`](https://github.com/NixOS/nixpkgs/commit/6caf1d1dc83017a9a9efeabc283f0621fe7ffd99)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18480827776

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ffda-network-setup-mode-send-request

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ffda-network-setup-mode-send-request

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ffda-network-setup-mode-send-request

---

Error logs: `x86_64-darwin`

ffda-network-setup-mode-send-request
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/qiygnn1ix42km03izrfd2bldfs6aq2az-community-packages-1493e17
source root is community-packages-1493e17
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
gcc   -o send-network-request send-network-request.c
make: gcc: No such file or directory
make: *** [Makefile:11: send-network-request] Error 127</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ffda-network-setup-mode-send-request

---

Error logs: `aarch64-darwin`

ffda-network-setup-mode-send-request
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/qiygnn1ix42km03izrfd2bldfs6aq2az-community-packages-1493e17
source root is community-packages-1493e17
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
gcc   -o send-network-request send-network-request.c
make: gcc: No such file or directory
make: *** [Makefile:11: send-network-request] Error 127</pre>
