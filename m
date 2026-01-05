From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linear-cli: init at 1.5.0
Date: Mon, 05 Jan 2026 02:51:35 +0000
Message-ID: <476537.c3708764165@nixpkgs.nixlore.dev>
In-Reply-To: <476537@nixpkgs.nixlore.dev>
References: <476537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476537#issuecomment-3708764165
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476537`
Commit: [`9cfdfb9a8f42da9fe0a2f402f1badd777f58e08c`](https://github.com/NixOS/nixpkgs/commit/9cfdfb9a8f42da9fe0a2f402f1badd777f58e08c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9cfdfb9a8f42da9fe0a2f402f1badd777f58e08c..pull/476537/head))
Merge: [`8c3d97500ed6c98ca5de435b1a0ce5e39d42b21c`](https://github.com/NixOS/nixpkgs/commit/8c3d97500ed6c98ca5de435b1a0ce5e39d42b21c)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/20703399348

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linear-cli

---

Error logs: `x86_64-linux`

linear-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/d75ry2r5pyfdk1l3qh7f248nza9941yw-linear-x86_64-unknown-linux-gnu.tar.xz
source root is linear-x86_64-unknown-linux-gnu
setting SOURCE_DATE_EPOCH to timestamp 1765900261 of file &quot;linear-x86_64-unknown-linux-gnu/README.md&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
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
/nix/store/n1k7lm072r5k3g6v6wb91d2q4sxcxddm-stdenv-linux/setup: line 259: /nix/store/8265d9srnc7b16c4w2kpi052829ji9c2-linear-cli-1.5.0/bin/linear: cannot execute: required file not found
/nix/store/n1k7lm072r5k3g6v6wb91d2q4sxcxddm-stdenv-linux/setup: line 259: /nix/store/8265d9srnc7b16c4w2kpi052829ji9c2-linear-cli-1.5.0/bin/linear: cannot execute: required file not found
/nix/store/n1k7lm072r5k3g6v6wb91d2q4sxcxddm-stdenv-linux/setup: line 259: /nix/store/8265d9srnc7b16c4w2kpi052829ji9c2-linear-cli-1.5.0/bin/linear: cannot execute: required file not found
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/8265d9srnc7b16c4w2kpi052829ji9c2-linear-cli-1.5.0/share/bash-completion/completions/linear.bash&#x27; does not exist or has zero size</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linear-cli

---

Error logs: `aarch64-linux`

linear-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/vshihm3frd5c8crl8z6ks6ncfbcg2cg4-linear-aarch64-unknown-linux-gnu.tar.xz
source root is linear-aarch64-unknown-linux-gnu
setting SOURCE_DATE_EPOCH to timestamp 1765900265 of file &quot;linear-aarch64-unknown-linux-gnu/linear&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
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
/nix/store/623vq1jy7wsmy3fgz0m5x5rlkr3f566i-stdenv-linux/setup: line 259: /nix/store/jviiqa062a98gg9kag44v3f0a2h78ncr-linear-cli-1.5.0/bin/linear: cannot execute: required file not found
/nix/store/623vq1jy7wsmy3fgz0m5x5rlkr3f566i-stdenv-linux/setup: line 259: /nix/store/jviiqa062a98gg9kag44v3f0a2h78ncr-linear-cli-1.5.0/bin/linear: cannot execute: required file not found
/nix/store/623vq1jy7wsmy3fgz0m5x5rlkr3f566i-stdenv-linux/setup: line 259: /nix/store/jviiqa062a98gg9kag44v3f0a2h78ncr-linear-cli-1.5.0/bin/linear: cannot execute: required file not found
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/jviiqa062a98gg9kag44v3f0a2h78ncr-linear-cli-1.5.0/share/bash-completion/completions/linear.bash&#x27; does not exist or has zero size</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- linear-cli

---

Error logs: `x86_64-darwin`

linear-cli
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1i4k9kknrc1q6f5k0w4pvq7r6lpyp1hg-linear-x86_64-apple-darwin.tar.xz
source root is linear-x86_64-apple-darwin
setting SOURCE_DATE_EPOCH to timestamp 1765900272 of file &quot;linear-x86_64-apple-darwin/linear&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
error: Could not find standalone binary section.
error: Could not find standalone binary section.
error: Could not find standalone binary section.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/fqlrcgd33wmw96rljrp11g7ivc6p2q25-linear-cli-1.5.0/share/bash-completion/completions/linear.bash&#x27; does not exist or has zero size</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- linear-cli
