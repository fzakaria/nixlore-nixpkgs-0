From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethrex-bin: init at 3.0.0 (Ethereum execution client)
Date: Thu, 23 Oct 2025 17:35:43 +0000
Message-ID: <452323.c3438275333@nixpkgs.nixlore.dev>
In-Reply-To: <452323@nixpkgs.nixlore.dev>
References: <452323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452323#issuecomment-3438275333
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452323`
Commit: [`bd957050663e6c7c7cdc7a4250d647b93b1e31fa`](https://github.com/NixOS/nixpkgs/commit/bd957050663e6c7c7cdc7a4250d647b93b1e31fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd957050663e6c7c7cdc7a4250d647b93b1e31fa..pull/452323/head))
Merge: [`5e66df780b3f06931cf8f1764163362b880c6c96`](https://github.com/NixOS/nixpkgs/commit/5e66df780b3f06931cf8f1764163362b880c6c96)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18752649031

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ethrex-bin

---

Error logs: `x86_64-linux`

ethrex-bin
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/xg6lqcwv5ik8gjaryi6x7fb3nv9qxi0m-ethrex-bin-3.0.0
shrinking /nix/store/xg6lqcwv5ik8gjaryi6x7fb3nv9qxi0m-ethrex-bin-3.0.0/bin/ethrex
checking for references to /build/ in /nix/store/xg6lqcwv5ik8gjaryi6x7fb3nv9qxi0m-ethrex-bin-3.0.0...
patching script interpreter paths in /nix/store/xg6lqcwv5ik8gjaryi6x7fb3nv9qxi0m-ethrex-bin-3.0.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
/nix/store/5qcd928pj1p0qxpn7lwg9prlfwsd581x-stdenv-linux/setup: line 1756: /nix/store/xg6lqcwv5ik8gjaryi6x7fb3nv9qxi0m-ethrex-bin-3.0.0/bin/ethrex: cannot execute: required file not found</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ethrex-bin

---

Error logs: `aarch64-linux`

ethrex-bin
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/lc7l0b335a75xghnfkfjfx9vs3vrswv0-ethrex-bin-3.0.0
shrinking /nix/store/lc7l0b335a75xghnfkfjfx9vs3vrswv0-ethrex-bin-3.0.0/bin/ethrex
checking for references to /build/ in /nix/store/lc7l0b335a75xghnfkfjfx9vs3vrswv0-ethrex-bin-3.0.0...
patching script interpreter paths in /nix/store/lc7l0b335a75xghnfkfjfx9vs3vrswv0-ethrex-bin-3.0.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
/nix/store/1fdq7hmc4xm4h813a9i7hpgcfxcccibr-stdenv-linux/setup: line 1756: /nix/store/lc7l0b335a75xghnfkfjfx9vs3vrswv0-ethrex-bin-3.0.0/bin/ethrex: cannot execute: required file not found</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ethrex-bin
