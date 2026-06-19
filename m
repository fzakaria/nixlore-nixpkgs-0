From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrun: 1.18.1 -> 1.19.0
Date: Fri, 19 Jun 2026 16:27:45 +0000
Message-ID: <532281.c4753275871@nixpkgs.nixlore.dev>
In-Reply-To: <532281@nixpkgs.nixlore.dev>
References: <532281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532281#issuecomment-4753275871
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532281`
Commit: `8d4affe421bded73a86eaacc88841bf872632c02`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- glances
- snouty

  :white_check_mark: 18 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-navigator
- apx
- apx-gui
- buildah
- cri-o
- crun
- hci
- hercules-ci-agent
- krunvm
- libkrun
- muvm
- out-of-tree
- podman
- podman-desktop
- python314Packages.ansible-builder
- ramalama
- sh4d0wup

---

glances
<pre>self = &lt;test_plugin_load.TestLoadHelperFunctions object at 0xffffee6c3b10&gt;

    def test_phys_core_returns_int(self):
        &quot;&quot;&quot;Test that phys_core returns an integer.&quot;&quot;&quot;
        cores = phys_core()
&gt;       assert isinstance(cores, int)
E       assert False
E        +  where False = isinstance(None, int)

tests/test_plugin_load.py:235: AssertionError
=============================== warnings summary ===============================
tests/test_webui_template_response.py::test_index_renders_with_installed_jinja2_templates
  /nix/store/22i54d7v3dgik2nnda73jals7063dcrq-python3.13-starlette-0.52.1/lib/python3.13/site-packages/starlette/templating.py:162: DeprecationWarning: The `name` is not the first parameter anymore. The first parameter should be the `Request` instance.
  Replace `TemplateResponse(name, {&quot;request&quot;: request})` by `TemplateResponse(request, name)`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_plugin_load.py::TestLoadHelperFunctions::test_phys_core_returns_int - assert False
= 1 failed, 616 passed, 14 skipped, 16 deselected, 1 warning in 70.18s (0:01:10) =</pre>

snouty
<pre>error: could not compile `serde` (build script) due to 1 previous error
error: could not compile `thiserror` (build script) due to 1 previous error
error: could not compile `httparse` (build script) due to 1 previous error
error: could not compile `libc` (build script) due to 1 previous error
error: could not compile `prettyplease` (build script) due to 1 previous error
error: could not compile `getrandom` (build script) due to 1 previous error
error: could not compile `owo-colors` (build script) due to 1 previous error
error: could not compile `parking_lot_core` (build script) due to 1 previous error
error: could not compile `ref-cast` (build script) due to 1 previous error
error: could not compile `object` (build script) due to 1 previous error
error: could not compile `schemars` (build script) due to 1 previous error
error: could not compile `native-tls` (build script) due to 1 previous error
error: could not compile `openssl` (build script) due to 1 previous error
error: could not compile `anyhow` (build script) due to 1 previous error
error: could not compile `getrandom` (build script) due to 1 previous error
error: could not compile `zerocopy` (build script) due to 1 previous error
error: could not compile `unicode-general-category` (build script) due to 1 previous error
error: could not compile `thiserror` (build script) due to 1 previous error
error: could not compile `rustix` (build script) due to 1 previous error
error: command `/nix/store/f8rxcxfwk1qhazprqnfji401x08xp9dr-cargo-1.95.0/bin/cargo test --no-run --message-format json-render-diagnostics --profile release --target aarch64-unknown-linux-gnu --offline` exited with code 101</pre>
