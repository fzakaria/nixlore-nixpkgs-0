From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aiosql aarch64-darwin
Date: Tue, 13 Jan 2026 12:31:31 +0000
Message-ID: <479663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479663
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Try to build aiosql on darwin.

### Can Hydra reproduce this build failure?

Yes

### Link to Hydra build job

https://hydra.nixos.org/build/319430908

### Relevant log output

```console
➜  nixpkgs git:(master) ✗ nix build .#python3Packages.aiosql
warning: Git tree '/Users/amadejk/Projects/nixpkgs' is dirty
error: builder for '/nix/store/g0a7klfyw9mpsjn8z48410qkmic3m12f-python3.13-aiosql-15.0.drv' failed with exit code 1;
       last 25 log lines:
       > ERROR tests/test_pg8000.py::test_delete - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_pg8000.py::test_insert_many - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_pg8000.py::test_select_value - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_pg8000.py::test_date_time - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_pg8000.py::test_execute_script - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_pg8000.py::test_modulo - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_sanity - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_something - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_cursor - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_record_query - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_parameterized_record_query - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_parameterized_query - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_select_one - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_select_value - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_modulo - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_delete - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_date_time - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_execute_script - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_object_attributes - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_record_class_query - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_select_cursor_context_manager - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_insert_returning - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_insert_many - port_for.exceptions.PortForException: Can't select a port
       > ERROR tests/test_psycopg3.py::test_select_value_dict - port_for.exceptions.PortForException: Can't select a port
       > ============ 42 passed, 11 skipped, 7 warnings, 45 errors in 0.93s =============
       For full logs, run:
           nix log /nix/store/g0a7klfyw9mpsjn8z48410qkmic3m12f-python3.13-aiosql-15.0.drv
```

### Additional context

_No response_

### System metadata

```
➜  nixpkgs git:(master) nix-shell -p nix-info --run "nix-info -m"
fetching github input 'github:NixOS/nixpkgs/nixpkgs-unstable'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: aarch64-darwin
Additional system types: aarch64-darwin, x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/amadejk/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gxpdrn2sw1xpymxmsrxc7c706b7higws-lix-2.94.0/share`
 - nixpkgs: `/nix/store/rcmh3pyadyy2rrv2xalgw9pcbfnw06j7-source
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479663
