From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ty: 0.0.99 -> 0.0.100
Date: Tue, 10 Nov 2026 14:05:42 +0000
Message-ID: <585735.c6769404848@nixpkgs.nixlore.dev>
In-Reply-To: <585735@nixpkgs.nixlore.dev>
References: <585735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585735#issuecomment-6769404848
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585735`
Commit: `b4a8b71f7d2d008989f4b9a7f31dddb22a86eeb6`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- nixos-test-driver
- nixosTests.simple-container
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- nixosTests.simple-vm
- tests.testers.lycheeLinkCheck.network

  ✅ 4 packages built:

- python314Packages.ty
- python313Packages.ty
- vscode-extensions.astral-sh.ty
- ty

---
### `aarch64-linux`

  ❌ 7 packages failed to build:

- nixos-test-driver
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- nixosTests.simple-vm
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- nixosTests.simple-container
- tests.testers.lycheeLinkCheck.network

  ✅ 4 packages built:

- python314Packages.ty
- python313Packages.ty
- ty
- vscode-extensions.astral-sh.ty

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- nixos-test-driver

  ✅ 4 packages built:

- python314Packages.ty
- ty
- python313Packages.ty
- vscode-extensions.astral-sh.ty

---

nixos-test-driver
<pre>Checking ------------------------------------------------------------ 9/14 files
Checking ----------------------------------------------------------- 10/14 files
Checking ----------------------------------------------------------- 11/14 files
Checking ----------------------------------------------------------- 12/14 files
Checking ----------------------------------------------------------- 13/14 files
Checking ----------------------------------------------------------- 14/14 files
warning[renamed-rule-in-ignore-comment]: Rule `unresolved-attribute` has been renamed to `missing-attribute`
  --&gt; test_driver/polling_condition.py:80:69
   |
80 |                 self.description = condition.__name__  # ty: ignore[unresolved-attribute]
   |                                                                     ^^^^^^^^^^^^^^^^^^^^
help: Replace `unresolved-attribute` with `missing-attribute`
   |
79 |             else:
   -                 self.description = condition.__name__  # ty: ignore[unresolved-attribute]
80 +                 self.description = condition.__name__  # ty: ignore[missing-attribute]
81 |         else:
   |

Found 1 diagnostic</pre>

---

nixos-test-driver
<pre>test_driver/machine/__init__.py .........                                [ 87%]
test_driver/machine/qmp.py .                                             [ 93%]
test_driver/polling_condition.py .                                       [100%]

============================== 16 passed in 0.60s ==============================
## run ty
warning[renamed-rule-in-ignore-comment]: Rule `unresolved-attribute` has been renamed to `missing-attribute`
  --&gt; test_driver/polling_condition.py:80:69
   |
80 |                 self.description = condition.__name__  # ty: ignore[unresolved-attribute]
   |                                                                     ^^^^^^^^^^^^^^^^^^^^
help: Replace `unresolved-attribute` with `missing-attribute`
   |
79 |             else:
   -                 self.description = condition.__name__  # ty: ignore[unresolved-attribute]
80 +                 self.description = condition.__name__  # ty: ignore[missing-attribute]
81 |         else:
   |

Found 1 diagnostic</pre>

---

nixos-test-driver
<pre>test_driver/machine/__init__.py .........                                [ 87%]
test_driver/machine/qmp.py .                                             [ 93%]
test_driver/polling_condition.py .                                       [100%]

============================== 16 passed in 0.18s ==============================
## run ty
warning[renamed-rule-in-ignore-comment]: Rule `unresolved-attribute` has been renamed to `missing-attribute`
  --&gt; test_driver/polling_condition.py:80:69
   |
80 |                 self.description = condition.__name__  # ty: ignore[unresolved-attribute]
   |                                                                     ^^^^^^^^^^^^^^^^^^^^
help: Replace `unresolved-attribute` with `missing-attribute`
   |
79 |             else:
   -                 self.description = condition.__name__  # ty: ignore[unresolved-attribute]
80 +                 self.description = condition.__name__  # ty: ignore[missing-attribute]
81 |         else:
   |

Found 1 diagnostic</pre>
