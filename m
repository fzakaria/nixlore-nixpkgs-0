From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 2.26.2 -> 2.28.1
Date: Fri, 22 May 2026 18:03:07 +0000
Message-ID: <518998.c4521496444@nixpkgs.nixlore.dev>
In-Reply-To: <518998@nixpkgs.nixlore.dev>
References: <518998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518998#issuecomment-4521496444
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518998`
Commit: [`2af6efc66c0a637a1430df36c3514aca8570ec94`](https://github.com/NixOS/nixpkgs/commit/2af6efc66c0a637a1430df36c3514aca8570ec94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2af6efc66c0a637a1430df36c3514aca8570ec94..pull/518998/head))
Merge: [`489ac04dded292a48d4d52624f04e518d28a49db`](https://github.com/NixOS/nixpkgs/commit/489ac04dded292a48d4d52624f04e518d28a49db)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26303427988

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518998-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vgwky7xyc3g5zpzxzkhkfc8lz5j1rygy-conan-2.28.1 \
  /nix/store/j0aps6549738yzvdaidrcprhgvafzh2j-conan-2.28.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518998-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kjj5i5qxa5kmy9fv3qfp8xb6511in804-conan-2.28.1 \
  /nix/store/n0ylsh1w423l0hyw3wp83vqh6fswk5vb-conan-2.28.1-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- conan

---

conan
<pre>
            apply_conandata_patches(conanfile)
            assert len(str(output.getvalue())) == 0

            conanfile.version = &quot;1.11.0&quot;
            apply_conandata_patches(conanfile)
&gt;           assert &#x27;mocked/ref: Apply patch (file): patches/0001-buildflatbuffers-cmake.patch\n&#x27; \
                   in output.getvalue()
E           AssertionError: assert &#x27;mocked/ref: Apply patch (file): patches/0001-buildflatbuffers-cmake.patch\n&#x27; in &#x27;  Apply patch (file): patches/0001-buildflatbuffers-cmake.patch\n  Apply patch (backport): Needed to build with modern clang compilers.\n&#x27;
E            +  where &#x27;  Apply patch (file): patches/0001-buildflatbuffers-cmake.patch\n  Apply patch (backport): Needed to build with modern clang compilers.\n&#x27; = &lt;built-in method getvalue of RedirectedTestOutput object at 0x7fffeec02140&gt;()
E            +    where &lt;built-in method getvalue of RedirectedTestOutput object at 0x7fffeec02140&gt; =   Apply patch (file): patches/0001-buildflatbuffers-cmake.patch\n  Apply patch (backport): Needed to build with modern clang compilers.\n.getvalue

test/unittests/tools/files/test_patches.py:233: AssertionError
=========================== short test summary info ============================
FAILED test/unittests/tools/files/test_patches.py::test_single_patch_type - AssertionError: assert &#x27;mocked/ref: ...patch_type)\n&#x27; == &#x27;  Apply patch (pa...
FAILED test/unittests/tools/files/test_patches.py::test_single_patch_description - AssertionError: assert &#x27;mocked/ref: ...description\n&#x27; == &#x27;  Apply patc...de...
FAILED test/unittests/tools/files/test_patches.py::test_single_patch_extra_fields - AssertionError: assert &#x27;mocked/ref: ...description\n&#x27; == &#x27;  Apply patc...de...
FAILED test/unittests/tools/files/test_patches.py::test_multiple_no_version - AssertionError: assert &#x27;mocked/ref: Apply patch (file): patches/0001-buildf...
FAILED test/unittests/tools/files/test_patches.py::test_multiple_with_version - AssertionError: assert &#x27;mocked/ref: Apply patch (file): patches/0001-buildf...
====== 5 failed, 4908 passed, 152 skipped, 1 xpassed in 164.90s (0:02:44) ======</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- conan

---

conan
<pre>
            apply_conandata_patches(conanfile)
            assert len(str(output.getvalue())) == 0

            conanfile.version = &quot;1.11.0&quot;
            apply_conandata_patches(conanfile)
&gt;           assert &#x27;mocked/ref: Apply patch (file): patches/0001-buildflatbuffers-cmake.patch\n&#x27; \
                   in output.getvalue()
E           AssertionError: assert &#x27;mocked/ref: Apply patch (file): patches/0001-buildflatbuffers-cmake.patch\n&#x27; in &#x27;  Apply patch (file): patches/0001-buildflatbuffers-cmake.patch\n  Apply patch (backport): Needed to build with modern clang compilers.\n&#x27;
E            +  where &#x27;  Apply patch (file): patches/0001-buildflatbuffers-cmake.patch\n  Apply patch (backport): Needed to build with modern clang compilers.\n&#x27; = &lt;built-in method getvalue of RedirectedTestOutput object at 0xffffed3fc1c0&gt;()
E            +    where &lt;built-in method getvalue of RedirectedTestOutput object at 0xffffed3fc1c0&gt; =   Apply patch (file): patches/0001-buildflatbuffers-cmake.patch\n  Apply patch (backport): Needed to build with modern clang compilers.\n.getvalue

test/unittests/tools/files/test_patches.py:233: AssertionError
=========================== short test summary info ============================
FAILED test/unittests/tools/files/test_patches.py::test_single_patch_type - AssertionError: assert &#x27;mocked/ref: ...patch_type)\n&#x27; == &#x27;  Apply patch (pa...
FAILED test/unittests/tools/files/test_patches.py::test_single_patch_description - AssertionError: assert &#x27;mocked/ref: ...description\n&#x27; == &#x27;  Apply patc...de...
FAILED test/unittests/tools/files/test_patches.py::test_single_patch_extra_fields - AssertionError: assert &#x27;mocked/ref: ...description\n&#x27; == &#x27;  Apply patc...de...
FAILED test/unittests/tools/files/test_patches.py::test_multiple_no_version - AssertionError: assert &#x27;mocked/ref: Apply patch (file): patches/0001-buildf...
FAILED test/unittests/tools/files/test_patches.py::test_multiple_with_version - AssertionError: assert &#x27;mocked/ref: Apply patch (file): patches/0001-buildf...
====== 5 failed, 4908 passed, 152 skipped, 1 xpassed in 110.83s (0:01:50) ======</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- conan

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- conan
