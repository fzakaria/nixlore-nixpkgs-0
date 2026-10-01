From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddccontrol-db: 20260922 -> 20260928
Date: Thu, 01 Oct 2026 21:42:43 +0000
Message-ID: <568517.c5941260159@nixpkgs.nixlore.dev>
In-Reply-To: <568517@nixpkgs.nixlore.dev>
References: <568517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568517#issuecomment-5941260159
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568517`
Commit: `2a6c495a80c75fdf24b6557106c123f68f83f734`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ddccontrol
- ddccontrol-db
- ddccontrol-dbgen

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- ddccontrol
- ddccontrol-db
- ddccontrol-dbgen

---

ddccontrol-dbgen
<pre>unpacking source archive /nix/store/wjb8rswsnqhgizr60nim9pxbvsr1jy25-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/ddccontrol-dbgen-0.1.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 6 --target x86_64-unknown-linux-gnu --offline --profile release --package\ ddccontrol-dbgen
error: unexpected argument &#x27;--package ddccontrol-dbgen&#x27; found

  tip: a similar argument exists: &#x27;--package&#x27;

Usage: cargo build --jobs &lt;N&gt; --target [&lt;TRIPLE&gt;] --offline --profile &lt;PROFILE-NAME&gt; --package [&lt;SPEC&gt;]

For more information, try &#x27;--help&#x27;.</pre>

---

ddccontrol-dbgen
<pre>unpacking source archive /nix/store/wjb8rswsnqhgizr60nim9pxbvsr1jy25-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/ddccontrol-dbgen-0.1.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 20 --target aarch64-unknown-linux-gnu --offline --profile release --package\ ddccontrol-dbgen
error: unexpected argument &#x27;--package ddccontrol-dbgen&#x27; found

  tip: a similar argument exists: &#x27;--package&#x27;

Usage: cargo build --jobs &lt;N&gt; --target [&lt;TRIPLE&gt;] --offline --profile &lt;PROFILE-NAME&gt; --package [&lt;SPEC&gt;]

For more information, try &#x27;--help&#x27;.</pre>
