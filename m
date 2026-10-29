From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crlite: init at 1.0.45-unstable-2026-11-30
Date: Thu, 29 Oct 2026 17:23:58 +0000
Message-ID: <580602.c6503639677@nixpkgs.nixlore.dev>
In-Reply-To: <580602@nixpkgs.nixlore.dev>
References: <580602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580602#issuecomment-6503639677
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580602`
Commit: `719a1013835ce7ef7415cca8c48edf8b629eaf2d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- rust-create-cascade

---

rust-create-cascade
<pre>Executing cargoSetupPostPatchHook
Validating consistency between /build/source/rust-create-cascade/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
warning: Cargo.toml: `package.edition` is unspecified, defaulting to `2015` while the latest is `2024`
warning: `rust-create-cascade` (manifest) generated 1 warning
error: failed to write /build/source/rust-create-cascade/Cargo.lock

Caused by:
  failed to open: /build/source/rust-create-cascade/Cargo.lock

Caused by:
  Permission denied (os error 13)</pre>
