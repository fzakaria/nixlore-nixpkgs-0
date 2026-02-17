From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mcp: init at 3.0.0-beta.10
Date: Tue, 17 Feb 2026 18:39:17 +0000
Message-ID: <491453.c3916477650@nixpkgs.nixlore.dev>
In-Reply-To: <491453@nixpkgs.nixlore.dev>
References: <491453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491453#issuecomment-3916477650
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491453`
Commit: [`08fa062ff8d5e73d9b5984bad742434a6a143d1a`](https://github.com/NixOS/nixpkgs/commit/08fa062ff8d5e73d9b5984bad742434a6a143d1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08fa062ff8d5e73d9b5984bad742434a6a143d1a..pull/491453/head))
Merge: [`698d53ac84a8b1fe91c6f5df16fc7bd1c5cf4a32`](https://github.com/NixOS/nixpkgs/commit/698d53ac84a8b1fe91c6f5df16fc7bd1c5cf4a32)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/22109623304

---
### `x86_64-linux`

  :x: 1 package failed to build:

- azure-mcp

---

Error logs: `x86_64-linux`

azure-mcp
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1f3g469iwrnbc77dix54k9l26cvsd430-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

Builder called die: Cannot wrap &#x27;/nix/store/7ydd6dcsckfipikx1w5ns0hxqz48k65y-azure-mcp-2.0.0-beta.19/share/azure-mcp/Azure.Mcp&#x27; because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/cp7i54jrkql572jljv4nsymn3w9bpiz3-make-shell-wrapper-hook/nix-support/setup-hook
46 makeShellWrapper /nix/store/cp7i54jrkql572jljv4nsymn3w9bpiz3-make-shell-wrapper-hook/nix-support/setup-hook
39 makeWrapper /nix/store/cp7i54jrkql572jljv4nsymn3w9bpiz3-make-shell-wrapper-hook/nix-support/setup-hook
1773 runPhase /nix/store/gidygr7l2i5kckd3zv9kfjcymxcycw6y-stdenv-linux/setup
1820 genericBuild /nix/store/gidygr7l2i5kckd3zv9kfjcymxcycw6y-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- azure-mcp

---

Error logs: `aarch64-linux`

azure-mcp
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ghm7v1dqgng5wp7qdflxab0zbbqmdwi5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

Builder called die: Cannot wrap &#x27;/nix/store/4d9hs2vqkn432s84lfc8sw6ksxiw0zrv-azure-mcp-2.0.0-beta.19/share/azure-mcp/Azure.Mcp&#x27; because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/91ly8dj6n9z84cvgqcrbq079wbfc7kds-make-shell-wrapper-hook/nix-support/setup-hook
46 makeShellWrapper /nix/store/91ly8dj6n9z84cvgqcrbq079wbfc7kds-make-shell-wrapper-hook/nix-support/setup-hook
39 makeWrapper /nix/store/91ly8dj6n9z84cvgqcrbq079wbfc7kds-make-shell-wrapper-hook/nix-support/setup-hook
1773 runPhase /nix/store/1h54q1q9l90ah5wkm5vadsjzamprriva-stdenv-linux/setup
1820 genericBuild /nix/store/1h54q1q9l90ah5wkm5vadsjzamprriva-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- azure-mcp

---

Error logs: `x86_64-darwin`

azure-mcp
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/z74g8j35iyw6vsi8fxifgsl7x6lfw992-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

Builder called die: Cannot wrap &#x27;/nix/store/z5z4krxa39lv47yhb101sifh8c6b6bc2-azure-mcp-2.0.0-beta.19/share/azure-mcp/Azure.Mcp&#x27; because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/m40gzqk2lpiih1g99nib968xlqzc9dkr-make-shell-wrapper-hook/nix-support/setup-hook
46 makeShellWrapper /nix/store/m40gzqk2lpiih1g99nib968xlqzc9dkr-make-shell-wrapper-hook/nix-support/setup-hook
39 makeWrapper /nix/store/m40gzqk2lpiih1g99nib968xlqzc9dkr-make-shell-wrapper-hook/nix-support/setup-hook
1781 runPhase /nix/store/c1gn5cs7ziwq98gxv38v3mpars797spl-stdenv-darwin/setup
1828 genericBuild /nix/store/c1gn5cs7ziwq98gxv38v3mpars797spl-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- azure-mcp

---

Error logs: `aarch64-darwin`

azure-mcp
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/jzxhr336wys5fj5ni61qf1jhvvvrdgk3-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

Builder called die: Cannot wrap &#x27;/nix/store/fhmjw4wp6wl72438h1vx2g4y2s6vqbvg-azure-mcp-2.0.0-beta.19/share/azure-mcp/Azure.Mcp&#x27; because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/x45l549axgmdxv2lccjs1b9qbgwx0llg-make-shell-wrapper-hook/nix-support/setup-hook
46 makeShellWrapper /nix/store/x45l549axgmdxv2lccjs1b9qbgwx0llg-make-shell-wrapper-hook/nix-support/setup-hook
39 makeWrapper /nix/store/x45l549axgmdxv2lccjs1b9qbgwx0llg-make-shell-wrapper-hook/nix-support/setup-hook
1781 runPhase /nix/store/kadgci668drg4iadff84lqr2dxx1x838-stdenv-darwin/setup
1828 genericBuild /nix/store/kadgci668drg4iadff84lqr2dxx1x838-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
