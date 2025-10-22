From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] louvain-community, arjun-cnf: fix build with cmake4
Date: Wed, 22 Oct 2025 10:33:56 +0000
Message-ID: <454506.c3431663539@nixpkgs.nixlore.dev>
In-Reply-To: <454506@nixpkgs.nixlore.dev>
References: <454506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454506#issuecomment-3431663539
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454506`
Commit: [`ca1811bd0cb2bca8e235a15411734d69faf8febf`](https://github.com/NixOS/nixpkgs/commit/ca1811bd0cb2bca8e235a15411734d69faf8febf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca1811bd0cb2bca8e235a15411734d69faf8febf..pull/454506/head))
Merge: [`574523772a7fd67eeffb592324ded78831c85280`](https://github.com/NixOS/nixpkgs/commit/574523772a7fd67eeffb592324ded78831c85280)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18713039705

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- approxmc
- arjun-cnf

  :white_check_mark: 1 package built:

- louvain-community

---

Error logs: `x86_64-linux`

arjun-cnf
<pre>patching file src/simplify.cpp
applying patch /nix/store/yiqypdn2by2n40bwl6jj1541lqfvacxz-fix-red-clause.patch
patching file src/arjun.cpp
patching file src/arjun.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/yammpk7n3kqf8ygnhdibv8mimr4f3qks-arjun-cnf-2.5.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/yammpk7n3kqf8ygnhdibv8mimr4f3qks-arjun-cnf-2.5.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/yammpk7n3kqf8ygnhdibv8mimr4f3qks-arjun-cnf-2.5.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/yammpk7n3kqf8ygnhdibv8mimr4f3qks-arjun-cnf-2.5.2/share/doc/arjun -DCMAKE_INSTALL_INFODIR=/nix/store/yammpk7n3kqf8ygnhdibv8mimr4f3qks-arjun-cnf-2.5.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/yammpk7n3kqf8ygnhdibv8mimr4f3qks-arjun-cnf-2.5.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/yammpk7n3kqf8ygnhdibv8mimr4f3qks-arjun-cnf-2.5.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/yammpk7n3kqf8ygnhdibv8mimr4f3qks-arjun-cnf-2.5.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/yammpk7n3kqf8ygnhdibv8mimr4f3qks-arjun-cnf-2.5.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/yammpk7n3kqf8ygnhdibv8mimr4f3qks-arjun-cnf-2.5.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/yammpk7n3kqf8ygnhdibv8mimr4f3qks-arjun-cnf-2.5.2
CMake Error at CMakeLists.txt:21 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- approxmc
- arjun-cnf

  :white_check_mark: 1 package built:

- louvain-community

---

Error logs: `aarch64-linux`

arjun-cnf
<pre>patching file src/simplify.cpp
applying patch /nix/store/yiqypdn2by2n40bwl6jj1541lqfvacxz-fix-red-clause.patch
patching file src/arjun.cpp
patching file src/arjun.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/xqf4piakqqnfsfmqqja6173zmlpgpkkb-arjun-cnf-2.5.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/xqf4piakqqnfsfmqqja6173zmlpgpkkb-arjun-cnf-2.5.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/xqf4piakqqnfsfmqqja6173zmlpgpkkb-arjun-cnf-2.5.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/xqf4piakqqnfsfmqqja6173zmlpgpkkb-arjun-cnf-2.5.2/share/doc/arjun -DCMAKE_INSTALL_INFODIR=/nix/store/xqf4piakqqnfsfmqqja6173zmlpgpkkb-arjun-cnf-2.5.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/xqf4piakqqnfsfmqqja6173zmlpgpkkb-arjun-cnf-2.5.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/xqf4piakqqnfsfmqqja6173zmlpgpkkb-arjun-cnf-2.5.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/xqf4piakqqnfsfmqqja6173zmlpgpkkb-arjun-cnf-2.5.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/xqf4piakqqnfsfmqqja6173zmlpgpkkb-arjun-cnf-2.5.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/xqf4piakqqnfsfmqqja6173zmlpgpkkb-arjun-cnf-2.5.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/xqf4piakqqnfsfmqqja6173zmlpgpkkb-arjun-cnf-2.5.2
CMake Error at CMakeLists.txt:21 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- louvain-community

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- louvain-community
