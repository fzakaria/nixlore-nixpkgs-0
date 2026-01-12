From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fickling: 0.1.6 -> 0.1.7
Date: Mon, 12 Jan 2026 17:39:41 +0000
Message-ID: <479237.c3739715070@nixpkgs.nixlore.dev>
In-Reply-To: <479237@nixpkgs.nixlore.dev>
References: <479237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479237#issuecomment-3739715070
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479237`
Commit: `fc24592abb22bc54715abc1c562a1d1e20328ef1`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python314Packages.fickling
- python314Packages.fickling.dist
- python314Packages.graphtage
- python314Packages.graphtage.dist

  :white_check_mark: 4 packages built:

- python313Packages.fickling
- python313Packages.fickling.dist
- python313Packages.graphtage
- python313Packages.graphtage.dist

---

Error logs: `aarch64-darwin`

python314Packages.fickling
<pre>            if name in _buffers:
                return _buffers[name]
        if &quot;_modules&quot; in self.__dict__:
            modules = self.__dict__[&quot;_modules&quot;]
            if name in modules:
                return modules[name]
&gt;       raise AttributeError(
            f&quot;&#x27;{type(self).__name__}&#x27; object has no attribute &#x27;{name}&#x27;&quot;
        )
E       AttributeError: &#x27;MobileNetV2&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?

/nix/store/h17yvi8qz45zakfscpb085fph0sqxw7l-python3.14-torch-2.9.1/lib/python3.14/site-packages/torch/nn/modules/module.py:1964: AttributeError
=========================== short test summary info ============================
FAILED test/test_pytorch.py::TestPyTorchModule::test_injection_combination - AttributeError: &#x27;MobileNetV2&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
FAILED test/test_pytorch.py::TestPyTorchModule::test_injection_insertion - AttributeError: &#x27;MobileNetV2&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
FAILED test/test_pytorch.py::TestPyTorchModule::test_pickled - AttributeError: &#x27;MobileNetV2&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
FAILED test/test_pytorch.py::TestPyTorchModule::test_torchscript_pickled - AttributeError: &#x27;MobileNetV2&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
FAILED test/test_pytorch.py::TestPyTorchModule::test_torchscript_wrapper - AttributeError: &#x27;MobileNetV2&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
FAILED test/test_pytorch.py::TestPyTorchModule::test_wrapper - AttributeError: &#x27;MobileNetV2&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
========================= 6 failed, 42 passed in 3.36s =========================</pre>
