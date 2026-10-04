From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: 10798 -> 11707
Date: Sun, 04 Oct 2026 19:09:58 +0000
Message-ID: <567063.c5983405530@nixpkgs.nixlore.dev>
In-Reply-To: <567063@nixpkgs.nixlore.dev>
References: <567063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567063#issuecomment-5983405530
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567063 --checkout commit`
Commit: `722608bc44988b690d08aa713ca338e6f2d83cbc`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- exo

  ❌ 2 packages failed to build:

- python314Packages.tinygrad
- python313Packages.tinygrad

  ✅ 2 packages built:

- python313Packages.gguf
- python314Packages.gguf

---

python314Packages.tinygrad
<pre>
test/null/test_device.py::TestDevice::test_env_online
  /nix/store/gc3636lzigd9yjiv4yqadw95l57cd4la-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while calling deallocator &lt;function LLVMCompiler.__del__ at 0x111d09590&gt;: None

  Traceback (most recent call last):
    File &quot;/nix/var/nix/b/5pi9hrv1l6kc36aksh4r71skzb/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/backend/test_dtype.py::TestFp8sConversions::test_float_to_fp8e4m3_extreme_values - AssertionError:
Items are not equal:
 ACTUAL: 127
 DESIRED: 126
= 1 failed, 4288 passed, 710 skipped, 36 xfailed, 36 warnings in 214.79s (0:03:34) =</pre>

python313Packages.tinygrad
<pre>test/null/test_device.py::TestDevice::test_env_online
  /nix/store/wl7ia0249hvv8fnpflkirdr4rd76ibv2-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored in: &lt;function LLVMCompiler.__del__ at 0x10d244180&gt;

  Traceback (most recent call last):
    File &quot;/nix/var/nix/b/41s6821da37b7c641z58pvi5yc/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/backend/test_dtype.py::TestFp8sConversions::test_float_to_fp8e4m3_extreme_values - AssertionError:
Items are not equal:
 ACTUAL: 127
 DESIRED: 126
= 1 failed, 4288 passed, 710 skipped, 36 xfailed, 36 warnings in 199.10s (0:03:19) =</pre>
