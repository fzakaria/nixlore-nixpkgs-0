From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumi: 3.192.0 -> 3.253.0
Date: Fri, 17 Jul 2026 16:50:54 +0000
Message-ID: <536699.c5005495061@nixpkgs.nixlore.dev>
In-Reply-To: <536699@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699#issuecomment-5005495061
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536699`
Commit: `fabe4a9ad0e26295f32a42a99a79ac0784d29b73`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- python313Packages.pulumi-aws-native
- python313Packages.pulumi-azure-native
- python313Packages.pulumi-command
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-kubernetes
- python313Packages.pulumi-linode
- python313Packages.pulumi-random
- python313Packages.pulumiverse-talos

  :x: 4 packages failed to build:

- python313Packages.pulumi
- python313Packages.pulumi-aws
- python314Packages.pulumi
- python314Packages.pulumi-aws

  :white_check_mark: 5 packages built:

- pulumi
- pulumiPackages.pulumi-bun
- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python

---
### `aarch64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- python313Packages.pulumi-aws-native
- python313Packages.pulumi-azure-native
- python313Packages.pulumi-command
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-kubernetes
- python313Packages.pulumi-linode
- python313Packages.pulumi-random
- python313Packages.pulumiverse-talos

  :x: 4 packages failed to build:

- python313Packages.pulumi
- python313Packages.pulumi-aws
- python314Packages.pulumi
- python314Packages.pulumi-aws

  :white_check_mark: 5 packages built:

- pulumi
- pulumiPackages.pulumi-bun
- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python

---
### `aarch64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- python313Packages.pulumi-aws-native
- python313Packages.pulumi-azure-native
- python313Packages.pulumi-command
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-kubernetes
- python313Packages.pulumi-linode
- python313Packages.pulumi-random
- python313Packages.pulumiverse-talos

  :x: 4 packages failed to build:

- python313Packages.pulumi
- python313Packages.pulumi-aws
- python314Packages.pulumi
- python314Packages.pulumi-aws

  :white_check_mark: 5 packages built:

- pulumi
- pulumiPackages.pulumi-bun
- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python

---

python313Packages.pulumi
<pre>
lib/test/test_stack_reference.py::test_stack_reference_output_details
  lib/test/test_stack_reference.py:30: PytestWarning: The test &lt;Function test_stack_reference_output_details&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pulumi.runtime.test

lib/test/test_stack_registers_outputs.py::test_component_registers_outputs
  lib/test/test_stack_registers_outputs.py:75: PytestWarning: The test &lt;Function test_component_registers_outputs&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pulumi.runtime.test

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_can_be_called - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_can_be_called_by_prop - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_can_passthrough - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_prints_warnings - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED lib/test/test_deprecated.py::DeprecatedTests::test_non_deprecated_can_be_called - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED lib/test/test_deprecated.py::DeprecatedTests::test_non_deprecated_can_be_called_by_prop - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR lib/test/runtime/test_resource_dep_cycle.py::test_pulumi_does_not_hang_on_dependency_cycle - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR lib/test/test_broken_dynamic_provider.py::test_pulumi_broken_dynamic_provider - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
============= 6 failed, 414 passed, 6 warnings, 2 errors in 4.10s ==============</pre>

python314Packages.pulumi
<pre>
lib/test/test_stack_reference.py::test_stack_reference_output_details
  lib/test/test_stack_reference.py:30: PytestWarning: The test &lt;Function test_stack_reference_output_details&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pulumi.runtime.test

lib/test/test_stack_registers_outputs.py::test_component_registers_outputs
  lib/test/test_stack_registers_outputs.py:75: PytestWarning: The test &lt;Function test_component_registers_outputs&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pulumi.runtime.test

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_can_be_called - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_can_be_called_by_prop - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_can_passthrough - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED lib/test/test_deprecated.py::DeprecatedTests::test_deprecated_prints_warnings - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED lib/test/test_deprecated.py::DeprecatedTests::test_non_deprecated_can_be_called - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED lib/test/test_deprecated.py::DeprecatedTests::test_non_deprecated_can_be_called_by_prop - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR lib/test/runtime/test_resource_dep_cycle.py::test_pulumi_does_not_hang_on_dependency_cycle - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR lib/test/test_broken_dynamic_provider.py::test_pulumi_broken_dynamic_provider - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
============= 6 failed, 414 passed, 6 warnings, 2 errors in 4.18s ==============</pre>
