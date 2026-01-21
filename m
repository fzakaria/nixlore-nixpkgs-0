From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-compat: fix
Date: Wed, 21 Jan 2026 22:54:59 +0000
Message-ID: <482456.c3781512407@nixpkgs.nixlore.dev>
In-Reply-To: <482456@nixpkgs.nixlore.dev>
References: <482456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482456#issuecomment-3781512407
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482456`
Commit: `0bbc7efe28cbae6d0a8b4700128dd96f40ec951a`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- napari
- napari.dist
- python313Packages.app-model
- python313Packages.app-model.dist
- python314Packages.app-model
- python314Packages.app-model.dist

  :white_check_mark: 4 packages built:

- python313Packages.pydantic-compat
- python313Packages.pydantic-compat.dist
- python314Packages.pydantic-compat
- python314Packages.pydantic-compat.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- napari
- napari.dist
- python313Packages.app-model
- python313Packages.app-model.dist
- python314Packages.app-model
- python314Packages.app-model.dist

  :white_check_mark: 4 packages built:

- python313Packages.pydantic-compat
- python313Packages.pydantic-compat.dist
- python314Packages.pydantic-compat
- python314Packages.pydantic-compat.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python313Packages.app-model
- python313Packages.app-model.dist
- python314Packages.app-model
- python314Packages.app-model.dist

  :white_check_mark: 4 packages built:

- python313Packages.pydantic-compat
- python313Packages.pydantic-compat.dist
- python314Packages.pydantic-compat
- python314Packages.pydantic-compat.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.app-model
- python313Packages.app-model.dist
- python314Packages.app-model
- python314Packages.app-model.dist

  :white_check_mark: 4 packages built:

- python313Packages.pydantic-compat
- python313Packages.pydantic-compat.dist
- python314Packages.pydantic-compat
- python314Packages.pydantic-compat.dist

---

Error logs: `x86_64-linux`

python313Packages.app-model
<pre>/nix/store/qafng1346w5fphdfxmn7z0vvb3dmm09i-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/registries/__init__.py:4: in &lt;module&gt;
    from ._keybindings_reg import KeyBindingsRegistry
/nix/store/qafng1346w5fphdfxmn7z0vvb3dmm09i-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/registries/_keybindings_reg.py:9: in &lt;module&gt;
    from app_model.types import KeyBinding
/nix/store/qafng1346w5fphdfxmn7z0vvb3dmm09i-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/__init__.py:5: in &lt;module&gt;
    from ._action import Action
/nix/store/qafng1346w5fphdfxmn7z0vvb3dmm09i-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_action.py:6: in &lt;module&gt;
    from ._keybinding_rule import KeyBindingRule
/nix/store/qafng1346w5fphdfxmn7z0vvb3dmm09i-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keybinding_rule.py:9: in &lt;module&gt;
    from ._keys import StandardKeyBinding
/nix/store/qafng1346w5fphdfxmn7z0vvb3dmm09i-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keys/__init__.py:2: in &lt;module&gt;
    from ._keybindings import KeyBinding, SimpleKeyBinding
/nix/store/qafng1346w5fphdfxmn7z0vvb3dmm09i-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keys/_keybindings.py:16: in &lt;module&gt;
    class SimpleKeyBinding(BaseModel):
/nix/store/qafng1346w5fphdfxmn7z0vvb3dmm09i-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keys/_keybindings.py:163: in SimpleKeyBinding
    @model_validator(mode=&quot;after&quot;)  # type: ignore
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/vl8j9xwmachvg3x55p2l3scl40baxhmh-python3.13-pydantic-2.12.4/lib/python3.13/site-packages/pydantic/functional_validators.py:725: in dec
    warnings.warn(
E   pydantic.warnings.PydanticDeprecatedSince212: Using `@model_validator` with mode=&#x27;after&#x27; on a classmethod is deprecated. Instead, use an instance method. See the documentation at https://docs.pydantic.dev/2.12/concepts/validators/#model-after-validator. Deprecated in Pydantic V2.12 to be removed in V3.0.</pre>

python314Packages.app-model
<pre>/nix/store/7qqf1v3vg0hm31bvhcc0pamsw5a95nkf-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/registries/__init__.py:4: in &lt;module&gt;
    from ._keybindings_reg import KeyBindingsRegistry
/nix/store/7qqf1v3vg0hm31bvhcc0pamsw5a95nkf-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/registries/_keybindings_reg.py:9: in &lt;module&gt;
    from app_model.types import KeyBinding
/nix/store/7qqf1v3vg0hm31bvhcc0pamsw5a95nkf-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/__init__.py:5: in &lt;module&gt;
    from ._action import Action
/nix/store/7qqf1v3vg0hm31bvhcc0pamsw5a95nkf-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_action.py:6: in &lt;module&gt;
    from ._keybinding_rule import KeyBindingRule
/nix/store/7qqf1v3vg0hm31bvhcc0pamsw5a95nkf-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keybinding_rule.py:9: in &lt;module&gt;
    from ._keys import StandardKeyBinding
/nix/store/7qqf1v3vg0hm31bvhcc0pamsw5a95nkf-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keys/__init__.py:2: in &lt;module&gt;
    from ._keybindings import KeyBinding, SimpleKeyBinding
/nix/store/7qqf1v3vg0hm31bvhcc0pamsw5a95nkf-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keys/_keybindings.py:16: in &lt;module&gt;
    class SimpleKeyBinding(BaseModel):
/nix/store/7qqf1v3vg0hm31bvhcc0pamsw5a95nkf-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keys/_keybindings.py:163: in SimpleKeyBinding
    @model_validator(mode=&quot;after&quot;)  # type: ignore
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/v0fq3sahvxzn25zg8clv3lcnxyq1d21s-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/functional_validators.py:725: in dec
    warnings.warn(
E   pydantic.warnings.PydanticDeprecatedSince212: Using `@model_validator` with mode=&#x27;after&#x27; on a classmethod is deprecated. Instead, use an instance method. See the documentation at https://docs.pydantic.dev/2.12/concepts/validators/#model-after-validator. Deprecated in Pydantic V2.12 to be removed in V3.0.</pre>

---

Error logs: `aarch64-linux`

python313Packages.app-model
<pre>/nix/store/2ps4xgm7lk2i92immxrxak79ikkpik8l-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/registries/__init__.py:4: in &lt;module&gt;
    from ._keybindings_reg import KeyBindingsRegistry
/nix/store/2ps4xgm7lk2i92immxrxak79ikkpik8l-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/registries/_keybindings_reg.py:9: in &lt;module&gt;
    from app_model.types import KeyBinding
/nix/store/2ps4xgm7lk2i92immxrxak79ikkpik8l-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/__init__.py:5: in &lt;module&gt;
    from ._action import Action
/nix/store/2ps4xgm7lk2i92immxrxak79ikkpik8l-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_action.py:6: in &lt;module&gt;
    from ._keybinding_rule import KeyBindingRule
/nix/store/2ps4xgm7lk2i92immxrxak79ikkpik8l-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keybinding_rule.py:9: in &lt;module&gt;
    from ._keys import StandardKeyBinding
/nix/store/2ps4xgm7lk2i92immxrxak79ikkpik8l-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keys/__init__.py:2: in &lt;module&gt;
    from ._keybindings import KeyBinding, SimpleKeyBinding
/nix/store/2ps4xgm7lk2i92immxrxak79ikkpik8l-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keys/_keybindings.py:16: in &lt;module&gt;
    class SimpleKeyBinding(BaseModel):
/nix/store/2ps4xgm7lk2i92immxrxak79ikkpik8l-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keys/_keybindings.py:163: in SimpleKeyBinding
    @model_validator(mode=&quot;after&quot;)  # type: ignore
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/m3fdyb0m6v3qbyf1vx9n729bairrbvnb-python3.13-pydantic-2.12.4/lib/python3.13/site-packages/pydantic/functional_validators.py:725: in dec
    warnings.warn(
E   pydantic.warnings.PydanticDeprecatedSince212: Using `@model_validator` with mode=&#x27;after&#x27; on a classmethod is deprecated. Instead, use an instance method. See the documentation at https://docs.pydantic.dev/2.12/concepts/validators/#model-after-validator. Deprecated in Pydantic V2.12 to be removed in V3.0.</pre>

python314Packages.app-model
<pre>/nix/store/lafgfns73jxhzxdhhf5zmikp6x4ng9ln-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/registries/__init__.py:4: in &lt;module&gt;
    from ._keybindings_reg import KeyBindingsRegistry
/nix/store/lafgfns73jxhzxdhhf5zmikp6x4ng9ln-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/registries/_keybindings_reg.py:9: in &lt;module&gt;
    from app_model.types import KeyBinding
/nix/store/lafgfns73jxhzxdhhf5zmikp6x4ng9ln-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/__init__.py:5: in &lt;module&gt;
    from ._action import Action
/nix/store/lafgfns73jxhzxdhhf5zmikp6x4ng9ln-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_action.py:6: in &lt;module&gt;
    from ._keybinding_rule import KeyBindingRule
/nix/store/lafgfns73jxhzxdhhf5zmikp6x4ng9ln-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keybinding_rule.py:9: in &lt;module&gt;
    from ._keys import StandardKeyBinding
/nix/store/lafgfns73jxhzxdhhf5zmikp6x4ng9ln-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keys/__init__.py:2: in &lt;module&gt;
    from ._keybindings import KeyBinding, SimpleKeyBinding
/nix/store/lafgfns73jxhzxdhhf5zmikp6x4ng9ln-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keys/_keybindings.py:16: in &lt;module&gt;
    class SimpleKeyBinding(BaseModel):
/nix/store/lafgfns73jxhzxdhhf5zmikp6x4ng9ln-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keys/_keybindings.py:163: in SimpleKeyBinding
    @model_validator(mode=&quot;after&quot;)  # type: ignore
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/d6i0bjhwax4bwazvspan434zdmm6wndb-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/functional_validators.py:725: in dec
    warnings.warn(
E   pydantic.warnings.PydanticDeprecatedSince212: Using `@model_validator` with mode=&#x27;after&#x27; on a classmethod is deprecated. Instead, use an instance method. See the documentation at https://docs.pydantic.dev/2.12/concepts/validators/#model-after-validator. Deprecated in Pydantic V2.12 to be removed in V3.0.</pre>

---

Error logs: `x86_64-darwin`

python313Packages.app-model
<pre>/nix/store/x29hbpd5nv6lblwifc60bb88f5b84bwn-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/registries/__init__.py:4: in &lt;module&gt;
    from ._keybindings_reg import KeyBindingsRegistry
/nix/store/x29hbpd5nv6lblwifc60bb88f5b84bwn-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/registries/_keybindings_reg.py:9: in &lt;module&gt;
    from app_model.types import KeyBinding
/nix/store/x29hbpd5nv6lblwifc60bb88f5b84bwn-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/__init__.py:5: in &lt;module&gt;
    from ._action import Action
/nix/store/x29hbpd5nv6lblwifc60bb88f5b84bwn-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_action.py:6: in &lt;module&gt;
    from ._keybinding_rule import KeyBindingRule
/nix/store/x29hbpd5nv6lblwifc60bb88f5b84bwn-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keybinding_rule.py:9: in &lt;module&gt;
    from ._keys import StandardKeyBinding
/nix/store/x29hbpd5nv6lblwifc60bb88f5b84bwn-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keys/__init__.py:2: in &lt;module&gt;
    from ._keybindings import KeyBinding, SimpleKeyBinding
/nix/store/x29hbpd5nv6lblwifc60bb88f5b84bwn-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keys/_keybindings.py:16: in &lt;module&gt;
    class SimpleKeyBinding(BaseModel):
/nix/store/x29hbpd5nv6lblwifc60bb88f5b84bwn-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keys/_keybindings.py:163: in SimpleKeyBinding
    @model_validator(mode=&quot;after&quot;)  # type: ignore
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/hhslhjl55q41h924yh20j7nyw9ryycx9-python3.13-pydantic-2.12.4/lib/python3.13/site-packages/pydantic/functional_validators.py:725: in dec
    warnings.warn(
E   pydantic.warnings.PydanticDeprecatedSince212: Using `@model_validator` with mode=&#x27;after&#x27; on a classmethod is deprecated. Instead, use an instance method. See the documentation at https://docs.pydantic.dev/2.12/concepts/validators/#model-after-validator. Deprecated in Pydantic V2.12 to be removed in V3.0.</pre>

python314Packages.app-model
<pre>/nix/store/hkpd4sr1zyskvw7wvxfkr3y7x4ijyk8x-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/registries/__init__.py:4: in &lt;module&gt;
    from ._keybindings_reg import KeyBindingsRegistry
/nix/store/hkpd4sr1zyskvw7wvxfkr3y7x4ijyk8x-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/registries/_keybindings_reg.py:9: in &lt;module&gt;
    from app_model.types import KeyBinding
/nix/store/hkpd4sr1zyskvw7wvxfkr3y7x4ijyk8x-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/__init__.py:5: in &lt;module&gt;
    from ._action import Action
/nix/store/hkpd4sr1zyskvw7wvxfkr3y7x4ijyk8x-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_action.py:6: in &lt;module&gt;
    from ._keybinding_rule import KeyBindingRule
/nix/store/hkpd4sr1zyskvw7wvxfkr3y7x4ijyk8x-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keybinding_rule.py:9: in &lt;module&gt;
    from ._keys import StandardKeyBinding
/nix/store/hkpd4sr1zyskvw7wvxfkr3y7x4ijyk8x-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keys/__init__.py:2: in &lt;module&gt;
    from ._keybindings import KeyBinding, SimpleKeyBinding
/nix/store/hkpd4sr1zyskvw7wvxfkr3y7x4ijyk8x-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keys/_keybindings.py:16: in &lt;module&gt;
    class SimpleKeyBinding(BaseModel):
/nix/store/hkpd4sr1zyskvw7wvxfkr3y7x4ijyk8x-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keys/_keybindings.py:163: in SimpleKeyBinding
    @model_validator(mode=&quot;after&quot;)  # type: ignore
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/qap60h6jlmpdl2m3qfp1a36h4pjpana1-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/functional_validators.py:725: in dec
    warnings.warn(
E   pydantic.warnings.PydanticDeprecatedSince212: Using `@model_validator` with mode=&#x27;after&#x27; on a classmethod is deprecated. Instead, use an instance method. See the documentation at https://docs.pydantic.dev/2.12/concepts/validators/#model-after-validator. Deprecated in Pydantic V2.12 to be removed in V3.0.</pre>

---

Error logs: `aarch64-darwin`

python313Packages.app-model
<pre>/nix/store/360jgvxjgxm0w7hfa5mrhid2gd3gdwmb-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/registries/__init__.py:4: in &lt;module&gt;
    from ._keybindings_reg import KeyBindingsRegistry
/nix/store/360jgvxjgxm0w7hfa5mrhid2gd3gdwmb-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/registries/_keybindings_reg.py:9: in &lt;module&gt;
    from app_model.types import KeyBinding
/nix/store/360jgvxjgxm0w7hfa5mrhid2gd3gdwmb-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/__init__.py:5: in &lt;module&gt;
    from ._action import Action
/nix/store/360jgvxjgxm0w7hfa5mrhid2gd3gdwmb-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_action.py:6: in &lt;module&gt;
    from ._keybinding_rule import KeyBindingRule
/nix/store/360jgvxjgxm0w7hfa5mrhid2gd3gdwmb-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keybinding_rule.py:9: in &lt;module&gt;
    from ._keys import StandardKeyBinding
/nix/store/360jgvxjgxm0w7hfa5mrhid2gd3gdwmb-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keys/__init__.py:2: in &lt;module&gt;
    from ._keybindings import KeyBinding, SimpleKeyBinding
/nix/store/360jgvxjgxm0w7hfa5mrhid2gd3gdwmb-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keys/_keybindings.py:16: in &lt;module&gt;
    class SimpleKeyBinding(BaseModel):
/nix/store/360jgvxjgxm0w7hfa5mrhid2gd3gdwmb-python3.13-app-model-0.4.0/lib/python3.13/site-packages/app_model/types/_keys/_keybindings.py:163: in SimpleKeyBinding
    @model_validator(mode=&quot;after&quot;)  # type: ignore
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/l9vr0z6wz4gg6npwvvs224z983q9wn8d-python3.13-pydantic-2.12.4/lib/python3.13/site-packages/pydantic/functional_validators.py:725: in dec
    warnings.warn(
E   pydantic.warnings.PydanticDeprecatedSince212: Using `@model_validator` with mode=&#x27;after&#x27; on a classmethod is deprecated. Instead, use an instance method. See the documentation at https://docs.pydantic.dev/2.12/concepts/validators/#model-after-validator. Deprecated in Pydantic V2.12 to be removed in V3.0.</pre>

python314Packages.app-model
<pre>/nix/store/r6wm7lzs7avis5jyk2hybar9g4wd7lqc-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/registries/__init__.py:4: in &lt;module&gt;
    from ._keybindings_reg import KeyBindingsRegistry
/nix/store/r6wm7lzs7avis5jyk2hybar9g4wd7lqc-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/registries/_keybindings_reg.py:9: in &lt;module&gt;
    from app_model.types import KeyBinding
/nix/store/r6wm7lzs7avis5jyk2hybar9g4wd7lqc-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/__init__.py:5: in &lt;module&gt;
    from ._action import Action
/nix/store/r6wm7lzs7avis5jyk2hybar9g4wd7lqc-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_action.py:6: in &lt;module&gt;
    from ._keybinding_rule import KeyBindingRule
/nix/store/r6wm7lzs7avis5jyk2hybar9g4wd7lqc-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keybinding_rule.py:9: in &lt;module&gt;
    from ._keys import StandardKeyBinding
/nix/store/r6wm7lzs7avis5jyk2hybar9g4wd7lqc-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keys/__init__.py:2: in &lt;module&gt;
    from ._keybindings import KeyBinding, SimpleKeyBinding
/nix/store/r6wm7lzs7avis5jyk2hybar9g4wd7lqc-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keys/_keybindings.py:16: in &lt;module&gt;
    class SimpleKeyBinding(BaseModel):
/nix/store/r6wm7lzs7avis5jyk2hybar9g4wd7lqc-python3.14-app-model-0.4.0/lib/python3.14/site-packages/app_model/types/_keys/_keybindings.py:163: in SimpleKeyBinding
    @model_validator(mode=&quot;after&quot;)  # type: ignore
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/2p20k2cy8cv4bnh90lj5lma3fzwf17r5-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/functional_validators.py:725: in dec
    warnings.warn(
E   pydantic.warnings.PydanticDeprecatedSince212: Using `@model_validator` with mode=&#x27;after&#x27; on a classmethod is deprecated. Instead, use an instance method. See the documentation at https://docs.pydantic.dev/2.12/concepts/validators/#model-after-validator. Deprecated in Pydantic V2.12 to be removed in V3.0.</pre>
