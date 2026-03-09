From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] air-sdk: init at 51.3.1.2; apm: init at 2.2.0
Date: Mon, 09 Mar 2026 03:33:35 +0000
Message-ID: <498098.c4020872816@nixpkgs.nixlore.dev>
In-Reply-To: <498098@nixpkgs.nixlore.dev>
References: <498098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498098#issuecomment-4020872816
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498098`
Commit: [`68d5aea6b30264e725f483b8ab031aafbcc00312`](https://github.com/NixOS/nixpkgs/commit/68d5aea6b30264e725f483b8ab031aafbcc00312) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68d5aea6b30264e725f483b8ab031aafbcc00312..pull/498098/head))
Merge: [`10cc8c613bca42878982ef18a8166b4a131bd74a`](https://github.com/NixOS/nixpkgs/commit/10cc8c613bca42878982ef18a8166b4a131bd74a)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/22837117045

---
### `x86_64-linux`

  :x: 1 package failed to build:

- apm

  :white_check_mark: 1 package built:

- air-sdk

---

Error logs: `x86_64-linux`

apm
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/bxwv9hacppcp8j31r8519bz6c9kg4kp7-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
/nix/store/ngizmjfcid1w7ck3zmqnr8dsqcxxcxrr-ant-1.10.15/bin/ant: cannot find the JDK or JRE</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- apm

  :white_check_mark: 1 package built:

- air-sdk

---

Error logs: `aarch64-linux`

apm
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/bxwv9hacppcp8j31r8519bz6c9kg4kp7-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
/nix/store/y9qk6gnb01m8nksaxf9bf06b60l2lx5f-ant-1.10.15/bin/ant: cannot find the JDK or JRE</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
