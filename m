From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Fri, 30 Oct 2026 17:35:27 +0000
Message-ID: <576696.c6529241166@nixpkgs.nixlore.dev>
In-Reply-To: <576696@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#issuecomment-6529241166
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576696`
Commit: `f57e6b80c16429e01e68663140078691a592cb30`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- fcitx5-mozc
- fcitx5-mozc-ut
- ibus-mozc (ibus-engines.mozc)
- ibus-engines.mozc-ut
- mozc
- mozc-ut
- emacs-mozc

  ✅ 1 package built:

- bazel_9

---
### `aarch64-linux`

  ❌ 7 packages failed to build:

- emacs-mozc
- fcitx5-mozc-ut
- ibus-mozc (ibus-engines.mozc)
- ibus-engines.mozc-ut
- mozc
- mozc-ut
- fcitx5-mozc

  ✅ 1 package built:

- bazel_9

---
### `aarch64-darwin`

  ✅ 1 package built:

- bazel_9

---

mozc
<pre>vendor_dir/rules_shell+/tests/bcr/test.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash&quot;
vendor_dir/rules_shell+/tests/bcr/bin.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash&quot;
vendor_dir/rules_shell+/tests/bcr/lib.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash&quot;
vendor_dir/rules_shell+/tests/bcr/bash_launcher/test.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash&quot;
vendor_dir/rules_shell+/tests/bcr/bash_launcher/bin.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash&quot;
vendor_dir/rules_shell+/tests/bcr/bash_launcher/lib.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash&quot;
vendor_dir/rules_shell+/tests/runfiles/runfiles_test.bash: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Extracting Bazel installation...
Starting local Bazel server (9.3.1- (@non-git)) and connecting to it...
Computing main repo mapping:
ERROR: Error computing the main repository mapping: Missing checksum for registry file https://bcr.bazel.build/modules/apple_support/2.5.2/MODULE.bazel not permitted with --lockfile_mode=error. Please run `bazel mod deps --lockfile_mode=update` to update your lockfile.
Computing main repo mapping:
</pre>

---

mozc
<pre>vendor_dir/bazel_lib+/e2e/write_source_files_symlinks.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/czx7cscpnqqmc9nwmbpnv2zcvck64mmf-bash-5.3p20/bin/bash&quot;
vendor_dir/bazel_lib+/e2e/write_source_files.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/czx7cscpnqqmc9nwmbpnv2zcvck64mmf-bash-5.3p20/bin/bash&quot;
vendor_dir/bazel_lib+/e2e/write_source_files_root.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/czx7cscpnqqmc9nwmbpnv2zcvck64mmf-bash-5.3p20/bin/bash&quot;
vendor_dir/bazel_lib+/tools/coreutils_mirror_release.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/czx7cscpnqqmc9nwmbpnv2zcvck64mmf-bash-5.3p20/bin/bash&quot;
vendor_dir/bazel_lib+/tools/release/delivery.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/czx7cscpnqqmc9nwmbpnv2zcvck64mmf-bash-5.3p20/bin/bash&quot;
vendor_dir/bazel_lib+/tools/release/create_versions.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/czx7cscpnqqmc9nwmbpnv2zcvck64mmf-bash-5.3p20/bin/bash&quot;
vendor_dir/bazel_lib+/tools/release/copy_release_artifacts.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/czx7cscpnqqmc9nwmbpnv2zcvck64mmf-bash-5.3p20/bin/bash&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Extracting Bazel installation...
Starting local Bazel server (9.3.1- (@non-git)) and connecting to it...
Computing main repo mapping:
ERROR: Error computing the main repository mapping: Missing checksum for registry file https://bcr.bazel.build/modules/apple_support/2.5.2/MODULE.bazel not permitted with --lockfile_mode=error. Please run `bazel mod deps --lockfile_mode=update` to update your lockfile.
Computing main repo mapping:
</pre>
