From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irtt: init at 0.9.1
Date: Sat, 27 Sep 2025 23:22:17 +0000
Message-ID: <440150.c3342108929@nixpkgs.nixlore.dev>
In-Reply-To: <440150@nixpkgs.nixlore.dev>
References: <440150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440150#issuecomment-3342108929
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440150`
Commit: [`06a26fa8b7ca8ee0f38abd3bfd0834d51da5a144`](https://github.com/NixOS/nixpkgs/commit/06a26fa8b7ca8ee0f38abd3bfd0834d51da5a144) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06a26fa8b7ca8ee0f38abd3bfd0834d51da5a144..pull/440150/head))
Merge: [`a2a13081e9bd6eb81f1cc8d6cd9f57de300bf6b5`](https://github.com/NixOS/nixpkgs/commit/a2a13081e9bd6eb81f1cc8d6cd9f57de300bf6b5)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/18066157315

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- irtt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- irtt

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- irtt

---

Error logs: `x86_64-darwin`

irtt
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/bhv4ghn7q0hwb6bn6c3psall4sdq79vi-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
Building subPackage ./cmd/irtt
# github.com/heistp/irtt/cmd/irtt
link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- irtt

---

Error logs: `aarch64-darwin`

irtt
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/bhv4ghn7q0hwb6bn6c3psall4sdq79vi-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
Building subPackage ./cmd/irtt
# github.com/heistp/irtt/cmd/irtt
link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg</pre>
