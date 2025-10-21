From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcork: fix build issue with cmake 4
Date: Tue, 21 Oct 2025 02:09:10 +0000
Message-ID: <454062.c3424392736@nixpkgs.nixlore.dev>
In-Reply-To: <454062@nixpkgs.nixlore.dev>
References: <454062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454062#issuecomment-3424392736
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454062`
Commit: [`012fbf5a34aa7ac1014a3c00d624a3b49ac8408a`](https://github.com/NixOS/nixpkgs/commit/012fbf5a34aa7ac1014a3c00d624a3b49ac8408a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/012fbf5a34aa7ac1014a3c00d624a3b49ac8408a..pull/454062/head))
Merge: [`cbfd464bf3ce5d8002e91f5c788a4e939effe2f7`](https://github.com/NixOS/nixpkgs/commit/cbfd464bf3ce5d8002e91f5c788a4e939effe2f7)

Logs: https://github.com/andrewzah/nixpkgs-review-gha/actions/runs/18670433781

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libcork

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libcork

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- libcork

---

Error logs: `x86_64-darwin`

libcork
<pre>-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/include/libcork/helpers
-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/include/libcork/helpers/errors.h
-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/include/libcork/helpers/gc.h
-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/include/libcork/helpers/posix.h
-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/include/libcork/config/version.h
-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/share/valgrind
-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/share/valgrind/libcork.supp
-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/lib/libcork.16.1.0.dylib
-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/lib/libcork.16.dylib
-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/lib/libcork.dylib
-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/lib/libcork.a
-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/lib/pkgconfig/libcork.pc
-- Installing: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/bin/cork-hash
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-6935-2498141460/ in /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3...
patching script interpreter paths in /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3
stripping (with command strip and flags -S) in  /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/lib /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/lib/libcork.so.1 points to a missing target: /nix/store/i0fhnal0g0myh23k2n48qnfcq2xx09m6-libcork-1.0.0--rc3/lib/libcork.so
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- libcork

---

Error logs: `aarch64-darwin`

libcork
<pre>-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/include/libcork/helpers
-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/include/libcork/helpers/errors.h
-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/include/libcork/helpers/gc.h
-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/include/libcork/helpers/posix.h
-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/include/libcork/config/version.h
-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/share/valgrind
-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/share/valgrind/libcork.supp
-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/lib/libcork.16.1.0.dylib
-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/lib/libcork.16.dylib
-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/lib/libcork.dylib
-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/lib/libcork.a
-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/lib/pkgconfig/libcork.pc
-- Installing: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/bin/cork-hash
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-13229-1485070379/ in /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3...
patching script interpreter paths in /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3
stripping (with command strip and flags -S) in  /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/lib /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/lib/libcork.so.1 points to a missing target: /nix/store/p9z66407hjm68jm64v8nyjf7jxbrfkl9-libcork-1.0.0--rc3/lib/libcork.so
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
