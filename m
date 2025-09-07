From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible_2_{16,17}: fix build
Date: Sun, 07 Sep 2025 02:30:19 +0000
Message-ID: <440320.c3263392825@nixpkgs.nixlore.dev>
In-Reply-To: <440320@nixpkgs.nixlore.dev>
References: <440320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440320#issuecomment-3263392825
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440320`
Commit: `87f48c0d09309333a123dcc4406f80d71825f0b6`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- ansible-doctor
- ansible-doctor.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist

  :white_check_mark: 42 packages built:

- ansible (ansible_2_19, python313Packages.ansible-core)
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_19.dist, python313Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- ansible_2_18
- ansible_2_18.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-core
- python312Packages.ansible-core.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist

---

Error logs: `x86_64-linux`

python312Packages.dynaconf
<pre>tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: b.yml :[Errno 2] No such file or directory: &#x27;b.yml&#x27;
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: c.yaml :[Errno 2] No such file or directory: &#x27;c.yaml&#x27;
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: d.yml :[Errno 2] No such file or directory: &#x27;d.yml&#x27;
    warnings.warn(

tests/test_yaml_loader.py::test_extra_yaml
  /build/source/dynaconf/base.py:1358: UserWarning: The use of YAML var is deprecated, please define multiple filepaths instead: e.g: SETTINGS_FILE_FOR_DYNACONF = &#x27;settings.py,settings.yaml,settings.toml&#x27; or INCLUDES_FOR_DYNACONF=[&#x27;path.toml&#x27;, &#x27;folder/*&#x27;]
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::test_envless_load_file - AssertionError: assert 42.1 == &#x27;From development env&#x27;
================= 1 failed, 404 passed, 229 warnings in 13.05s =================</pre>

python313Packages.dynaconf
<pre>tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: a.yaml :[Errno 2] No such file or directory: &#x27;a.yaml&#x27;
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: b.yml :[Errno 2] No such file or directory: &#x27;b.yml&#x27;
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: c.yaml :[Errno 2] No such file or directory: &#x27;c.yaml&#x27;
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /build/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: d.yml :[Errno 2] No such file or directory: &#x27;d.yml&#x27;
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::test_envless_load_file - AssertionError: assert 42.1 == &#x27;From development env&#x27;
================= 1 failed, 404 passed, 229 warnings in 13.06s =================</pre>
