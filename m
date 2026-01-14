From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noise-repellent: 0.2.3 -> 0.2.5
Date: Wed, 14 Jan 2026 21:15:05 +0000
Message-ID: <480161.c3751747228@nixpkgs.nixlore.dev>
In-Reply-To: <480161@nixpkgs.nixlore.dev>
References: <480161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480161#issuecomment-3751747228
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480161`
Commit: [`a37296c6c635488af6bc4d2b756cf528da592fd5`](https://github.com/NixOS/nixpkgs/commit/a37296c6c635488af6bc4d2b756cf528da592fd5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a37296c6c635488af6bc4d2b756cf528da592fd5..pull/480161/head))
Merge: [`a4187100fd6573ec40912a42c3c74748d2d64bf4`](https://github.com/NixOS/nixpkgs/commit/a4187100fd6573ec40912a42c3c74748d2d64bf4)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21009827770

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libspecbleach
- noise-repellent

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libspecbleach
- noise-repellent

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- noise-repellent

  :white_check_mark: 1 package built:

- libspecbleach

---

Error logs: `x86_64-darwin`

noise-repellent
<pre>    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;/nix/store/qq1siw85hnysqdsszp9pss5dic7k496w-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/minstall.py&quot;, line 563, in do_install
    self.install_targets(d, dm, destdir, fullprefix)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/qq1siw85hnysqdsszp9pss5dic7k496w-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/minstall.py&quot;, line 765, in install_targets
    file_copied = self.do_copyfile(fname, outname, makedirs=(dm, outdir))
  File &quot;/nix/store/qq1siw85hnysqdsszp9pss5dic7k496w-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/minstall.py&quot;, line 428, in do_copyfile
    dirmaker.makedirs(outdir, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/qq1siw85hnysqdsszp9pss5dic7k496w-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/minstall.py&quot;, line 109, in makedirs
    self.makedirs_impl(path, exist_ok=exist_ok)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/qq1siw85hnysqdsszp9pss5dic7k496w-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/minstall.py&quot;, line 328, in makedirs
    os.makedirs(*args, **kwargs)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen os&gt;&quot;, line 218, in makedirs
  File &quot;&lt;frozen os&gt;&quot;, line 228, in makedirs
PermissionError: [Errno 1] Operation not permitted: &#x27;/Library/Audio/Plug-Ins/LV2&#x27;

ERROR: Unhandled python OSError. This is probably not a Meson bug, but an issue with your build environment.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- noise-repellent

  :white_check_mark: 1 package built:

- libspecbleach

---

Error logs: `aarch64-darwin`

noise-repellent
<pre>    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;/nix/store/na7mgypgpimq2557myjr7v3785ww0g7h-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/minstall.py&quot;, line 563, in do_install
    self.install_targets(d, dm, destdir, fullprefix)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/na7mgypgpimq2557myjr7v3785ww0g7h-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/minstall.py&quot;, line 765, in install_targets
    file_copied = self.do_copyfile(fname, outname, makedirs=(dm, outdir))
  File &quot;/nix/store/na7mgypgpimq2557myjr7v3785ww0g7h-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/minstall.py&quot;, line 428, in do_copyfile
    dirmaker.makedirs(outdir, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/na7mgypgpimq2557myjr7v3785ww0g7h-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/minstall.py&quot;, line 109, in makedirs
    self.makedirs_impl(path, exist_ok=exist_ok)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/na7mgypgpimq2557myjr7v3785ww0g7h-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/minstall.py&quot;, line 328, in makedirs
    os.makedirs(*args, **kwargs)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen os&gt;&quot;, line 218, in makedirs
  File &quot;&lt;frozen os&gt;&quot;, line 228, in makedirs
PermissionError: [Errno 1] Operation not permitted: &#x27;/Library/Audio/Plug-Ins/LV2&#x27;

ERROR: Unhandled python OSError. This is probably not a Meson bug, but an issue with your build environment.</pre>
