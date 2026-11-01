From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport release-26.05] cargo-binstall: 1.19.1 -> 1.26.2
Date: Sun, 01 Nov 2026 20:20:12 +0000
Message-ID: <581907.c6563359726@nixpkgs.nixlore.dev>
In-Reply-To: <581907@nixpkgs.nixlore.dev>
References: <581907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581907#issuecomment-6563359726
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581907 --tests`
Commit: `ab4f9f61efc4a2d2ce8966be174521c7f85f873d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- cargo-binstall

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- cargo-binstall

---
### `x86_64-darwin`

  ❌ 1 package failed to build:

- cargo-binstall

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- cargo-binstall

---

cargo-binstall
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 6 --target x86_64-unknown-linux-gnu --offline --profile release --no-default-features --features=fancy-no-backtrace\,git\,pkg-config\,rustls\,trust-dns\,zstd-thin -p cargo-binstall
error: rustc 1.95.0 is not supported by the following packages:
  cargo-binstall@1.26.2 requires rustc 1.96.1
  cargo-binstall@1.26.2 requires rustc 1.96.1
  cargo-binstall@1.26.2 requires rustc 1.96.1
  cargo-binstall@1.26.2 requires rustc 1.96.1
  vergen@10.0.3 requires rustc 1.96.0
  vergen@10.0.3 requires rustc 1.96.0
  vergen@10.0.3 requires rustc 1.96.0
  vergen-gitcl@10.0.3 requires rustc 1.96.0
  vergen-gitcl@10.0.3 requires rustc 1.96.0
  vergen-gitcl@10.0.3 requires rustc 1.96.0
  vergen-lib@10.0.3 requires rustc 1.96.0
  vergen-lib@10.0.3 requires rustc 1.96.0
  vergen-lib@10.0.3 requires rustc 1.96.0
</pre>

---

cargo-binstall
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing cargoBuildHook
cargoBuildHook flags: -j 20 --target aarch64-unknown-linux-gnu --offline --profile release --no-default-features --features=fancy-no-backtrace\,git\,pkg-config\,rustls\,trust-dns\,zstd-thin -p cargo-binstall
error: rustc 1.95.0 is not supported by the following packages:
  cargo-binstall@1.26.2 requires rustc 1.96.1
  cargo-binstall@1.26.2 requires rustc 1.96.1
  cargo-binstall@1.26.2 requires rustc 1.96.1
  cargo-binstall@1.26.2 requires rustc 1.96.1
  vergen@10.0.3 requires rustc 1.96.0
  vergen@10.0.3 requires rustc 1.96.0
  vergen@10.0.3 requires rustc 1.96.0
  vergen-gitcl@10.0.3 requires rustc 1.96.0
  vergen-gitcl@10.0.3 requires rustc 1.96.0
  vergen-gitcl@10.0.3 requires rustc 1.96.0
  vergen-lib@10.0.3 requires rustc 1.96.0
  vergen-lib@10.0.3 requires rustc 1.96.0
  vergen-lib@10.0.3 requires rustc 1.96.0
</pre>

---

cargo-binstall
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing cargoBuildHook
cargoBuildHook flags: -j 2 --target aarch64-apple-darwin --offline --profile release --no-default-features --features=fancy-no-backtrace\,git\,pkg-config\,rustls\,trust-dns\,zstd-thin -p cargo-binstall
error: rustc 1.95.0 is not supported by the following packages:
  cargo-binstall@1.26.2 requires rustc 1.96.1
  cargo-binstall@1.26.2 requires rustc 1.96.1
  cargo-binstall@1.26.2 requires rustc 1.96.1
  cargo-binstall@1.26.2 requires rustc 1.96.1
  vergen@10.0.3 requires rustc 1.96.0
  vergen@10.0.3 requires rustc 1.96.0
  vergen@10.0.3 requires rustc 1.96.0
  vergen-gitcl@10.0.3 requires rustc 1.96.0
  vergen-gitcl@10.0.3 requires rustc 1.96.0
  vergen-gitcl@10.0.3 requires rustc 1.96.0
  vergen-lib@10.0.3 requires rustc 1.96.0
  vergen-lib@10.0.3 requires rustc 1.96.0
  vergen-lib@10.0.3 requires rustc 1.96.0
</pre>
