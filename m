From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.granian: 2.6.1 -> 2.7.2
Date: Thu, 12 Mar 2026 18:51:36 +0000
Message-ID: <499209.c4049195598@nixpkgs.nixlore.dev>
In-Reply-To: <499209@nixpkgs.nixlore.dev>
References: <499209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499209#issuecomment-4049195598
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499209`
Commit: [`9c14f16f36fa687feae312dacb3c59fd36239b43`](https://github.com/NixOS/nixpkgs/commit/9c14f16f36fa687feae312dacb3c59fd36239b43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c14f16f36fa687feae312dacb3c59fd36239b43..pull/499209/head))
Merge: [`6c19ed74ceed9430cd5b0f9a9c104d174242e382`](https://github.com/NixOS/nixpkgs/commit/6c19ed74ceed9430cd5b0f9a9c104d174242e382)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/23016019427

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist

  :white_check_mark: 10 packages built:

- glitchtip
- granian (python313Packages.granian)
- granian.dist (python313Packages.granian.dist)
- paperless-ngx
- paperless-ngx.dist
- python314Packages.granian
- python314Packages.granian.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

python313Packages.reflex
<pre>  /build/source/reflex/utils/types.py:382: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    and hasattr(cls.__fields__[field_name], &quot;annotation&quot;)

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:383: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    and not isinstance(cls.__fields__[field_name].annotation, (str, ForwardRef))

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:385: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    return cls.__fields__[field_name].annotation

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /build/source/reflex/state.py:1917: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    if key in hinted_args.__fields__

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_expire_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token 0d2eabb3-d...
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token 02a7f7a9-2...
=== 2 failed, 3508 passed, 17 skipped, 31 deselected, 75 warnings in 37.32s ====</pre>

python314Packages.reflex
<pre>tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:382: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    and hasattr(cls.__fields__[field_name], &quot;annotation&quot;)

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:383: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    and not isinstance(cls.__fields__[field_name].annotation, (str, ForwardRef))

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:385: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    return cls.__fields__[field_name].annotation

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /build/source/reflex/state.py:1917: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    if key in hinted_args.__fields__

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token cd64f330-c...
= 1 failed, 3509 passed, 17 skipped, 31 deselected, 76 warnings in 65.27s (0:01:05) =</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist

  :white_check_mark: 14 packages built:

- glitchtip
- granian (python313Packages.granian)
- granian.dist (python313Packages.granian.dist)
- paperless-ngx
- paperless-ngx.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python314Packages.granian
- python314Packages.granian.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `aarch64-linux`

python314Packages.reflex
<pre>tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:382: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    and hasattr(cls.__fields__[field_name], &quot;annotation&quot;)

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:383: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    and not isinstance(cls.__fields__[field_name].annotation, (str, ForwardRef))

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:385: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    return cls.__fields__[field_name].annotation

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /build/source/reflex/state.py:1917: PydanticDeprecatedSince20: The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    if key in hinted_args.__fields__

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token b90f9651-7...
=== 1 failed, 3509 passed, 17 skipped, 31 deselected, 76 warnings in 31.26s ====</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist

  :white_check_mark: 7 packages built:

- glitchtip
- granian (python313Packages.granian)
- granian.dist (python313Packages.granian.dist)
- paperless-ngx
- paperless-ngx.dist
- python314Packages.granian
- python314Packages.granian.dist
