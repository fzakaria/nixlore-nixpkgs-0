From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] protoc-gen-grpc-java: 1.73.0 -> 1.75.0
Date: Sat, 04 Oct 2025 20:57:38 +0000
Message-ID: <445373.c3368535794@nixpkgs.nixlore.dev>
In-Reply-To: <445373@nixpkgs.nixlore.dev>
References: <445373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445373#issuecomment-3368535794
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445373`
Commit: [`2357bb29766320f1fdec4c9fad7d99b1b56622cd`](https://github.com/NixOS/nixpkgs/commit/2357bb29766320f1fdec4c9fad7d99b1b56622cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2357bb29766320f1fdec4c9fad7d99b1b56622cd..pull/445373/head))
Merge: [`9015002cf4ffac5026ee575f889b1d8d658b3725`](https://github.com/NixOS/nixpkgs/commit/9015002cf4ffac5026ee575f889b1d8d658b3725)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18249390405

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- protoc-gen-grpc-java

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- protoc-gen-grpc-java

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- protoc-gen-grpc-java

---

Error logs: `x86_64-darwin`

protoc-gen-grpc-java
<pre>stripping (with command strip and flags -S) in  /nix/store/0hjj4g7pbi6a89nz0pyf0s0g48ygry10-protoc-gen-grpc-java-1.75.0/bin
Traceback (most recent call last):
  File &quot;/nix/store/arkxfrm9drbvm4h8c61sr58w64swy4hx-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 462, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8myvchxhzw4dx551s866ix6i354lpicw-python3-3.12.11/lib/python3.12/contextlib.py&quot;, line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File &quot;/nix/store/arkxfrm9drbvm4h8c61sr58w64swy4hx-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ^^^^^^^^^^^^^^^
  File &quot;/nix/store/6xkbsxallgpfz2l1d7g77hirb2lkmfb9-python3-3.12.11-env/lib/python3.12/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
  File &quot;/nix/store/6xkbsxallgpfz2l1d7g77hirb2lkmfb9-python3-3.12.11-env/lib/python3.12/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
  File &quot;/nix/store/6xkbsxallgpfz2l1d7g77hirb2lkmfb9-python3-3.12.11-env/lib/python3.12/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
  File &quot;/nix/store/6xkbsxallgpfz2l1d7g77hirb2lkmfb9-python3-3.12.11-env/lib/python3.12/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- protoc-gen-grpc-java

---

Error logs: `aarch64-darwin`

protoc-gen-grpc-java
<pre>stripping (with command strip and flags -S) in  /nix/store/48rfavz8dqcf0cmd4ljnf4sqzpq33jaw-protoc-gen-grpc-java-1.75.0/bin
Traceback (most recent call last):
  File &quot;/nix/store/hq2h609hxpq4g4wxicnca5f7y52bcrfp-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 462, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/v21kg4vm7yy0wflh0avkibz0shk86jn8-python3-3.12.11/lib/python3.12/contextlib.py&quot;, line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File &quot;/nix/store/hq2h609hxpq4g4wxicnca5f7y52bcrfp-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ^^^^^^^^^^^^^^^
  File &quot;/nix/store/dsbhiimf9s298nf8h320p0kg5fjmgwl8-python3-3.12.11-env/lib/python3.12/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
  File &quot;/nix/store/dsbhiimf9s298nf8h320p0kg5fjmgwl8-python3-3.12.11-env/lib/python3.12/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
  File &quot;/nix/store/dsbhiimf9s298nf8h320p0kg5fjmgwl8-python3-3.12.11-env/lib/python3.12/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
  File &quot;/nix/store/dsbhiimf9s298nf8h320p0kg5fjmgwl8-python3-3.12.11-env/lib/python3.12/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>
