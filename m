From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: unbreak on darwin by using apple-sdk_15
Date: Sun, 10 Aug 2025 09:37:44 +0000
Message-ID: <432470.c3172504230@nixpkgs.nixlore.dev>
In-Reply-To: <432470@nixpkgs.nixlore.dev>
References: <432470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432470#issuecomment-3172504230
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 432470`
Commit: `a188ff8f04c416199643f4941c7aaeb0ac6d7ad1`

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- alpaca
- chatd
- ollama

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- chatd

  :white_check_mark: 2 packages built:

- alpaca
- ollama

---

Error logs: `aarch64-darwin`

chatd
<pre>@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }

Builder called die: Cannot wrap '/nix/store/z6i9cialjqvdvfac6sx63bwpryj3mma3-ollama-0.11.4/bin/ollama' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/hj476081b108i8q198hslnyahlcxxh89-make-shell-wrapper-hook/nix-support/setup-hook
46 makeShellWrapper /nix/store/hj476081b108i8q198hslnyahlcxxh89-make-shell-wrapper-hook/nix-support/setup-hook
39 makeWrapper /nix/store/hj476081b108i8q198hslnyahlcxxh89-make-shell-wrapper-hook/nix-support/setup-hook
1781 runPhase /nix/store/wh4pfajrrg24pziy70g6q1zsc2s4dpb4-stdenv-darwin/setup
1817 genericBuild /nix/store/wh4pfajrrg24pziy70g6q1zsc2s4dpb4-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/vj1c3wf9c11a0qs6p3ymfvrnsdgsdcbq-source-stdenv.sh
</pre>
