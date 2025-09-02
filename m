From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devito: 4.8.20 -> 4.8.21
Date: Tue, 02 Sep 2025 15:44:51 +0000
Message-ID: <439598.c3245884419@nixpkgs.nixlore.dev>
In-Reply-To: <439598@nixpkgs.nixlore.dev>
References: <439598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439598#issuecomment-3245884419
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439598`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17408562183

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.devito
- python312Packages.devito.dist
- python313Packages.devito
- python313Packages.devito.dist

---

Error logs: `x86_64-linux`

python312Packages.devito
<pre>  File &quot;/nix/store/m41g7i16zq9qn4rdn7ps1lz76s01yc60-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 224, in init_configuration
    configuration.initialize()
  File &quot;/nix/store/m41g7i16zq9qn4rdn7ps1lz76s01yc60-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 130, in initialize
    self[k] = v
    ~~~~^^^
  File &quot;/nix/store/m41g7i16zq9qn4rdn7ps1lz76s01yc60-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 62, in wrapper
    return func(self, key, value)
           ^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/m41g7i16zq9qn4rdn7ps1lz76s01yc60-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 53, in wrapper
    return func(self, key, value)
           ^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/m41g7i16zq9qn4rdn7ps1lz76s01yc60-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 84, in __setitem__
    value = self._update_functions[key](value)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/m41g7i16zq9qn4rdn7ps1lz76s01yc60-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/__init__.py&quot;, line 73, in &lt;lambda&gt;
    callback=lambda i: compiler_registry[i](name=i))
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/m41g7i16zq9qn4rdn7ps1lz76s01yc60-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/arch/compiler.py&quot;, line 195, in __init__
    super().__init__(**kwargs)
TypeError: GCCToolchain.__init__() missing 12 required positional arguments: &#x27;library_dirs&#x27;, &#x27;libraries&#x27;, &#x27;include_dirs&#x27;, &#x27;features&#x27;, &#x27;cc&#x27;, &#x27;ld&#x27;, &#x27;cflags&#x27;, &#x27;ldflags&#x27;, &#x27;defines&#x27;, &#x27;undefines&#x27;, &#x27;so_ext&#x27;, and &#x27;o_ext&#x27;</pre>

python313Packages.devito
<pre>    ~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/2jk3v71fa62jyvbqkwjd7a5xhs4zdqsy-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 224, in init_configuration
    configuration.initialize()
    ~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/2jk3v71fa62jyvbqkwjd7a5xhs4zdqsy-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 130, in initialize
    self[k] = v
    ~~~~^^^
  File &quot;/nix/store/2jk3v71fa62jyvbqkwjd7a5xhs4zdqsy-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 62, in wrapper
    return func(self, key, value)
  File &quot;/nix/store/2jk3v71fa62jyvbqkwjd7a5xhs4zdqsy-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 53, in wrapper
    return func(self, key, value)
  File &quot;/nix/store/2jk3v71fa62jyvbqkwjd7a5xhs4zdqsy-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 84, in __setitem__
    value = self._update_functions[key](value)
  File &quot;/nix/store/2jk3v71fa62jyvbqkwjd7a5xhs4zdqsy-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/__init__.py&quot;, line 73, in &lt;lambda&gt;
    callback=lambda i: compiler_registry[i](name=i))
                       ~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/nix/store/2jk3v71fa62jyvbqkwjd7a5xhs4zdqsy-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/arch/compiler.py&quot;, line 195, in __init__
    super().__init__(**kwargs)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
TypeError: GCCToolchain.__init__() missing 12 required positional arguments: &#x27;library_dirs&#x27;, &#x27;libraries&#x27;, &#x27;include_dirs&#x27;, &#x27;features&#x27;, &#x27;cc&#x27;, &#x27;ld&#x27;, &#x27;cflags&#x27;, &#x27;ldflags&#x27;, &#x27;defines&#x27;, &#x27;undefines&#x27;, &#x27;so_ext&#x27;, and &#x27;o_ext&#x27;</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.devito
- python312Packages.devito.dist
- python313Packages.devito
- python313Packages.devito.dist

---

Error logs: `aarch64-linux`

python312Packages.devito
<pre>  File &quot;/nix/store/07r046dkm4ffmjaqjpwd0qm98f3fqp9d-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 224, in init_configuration
    configuration.initialize()
  File &quot;/nix/store/07r046dkm4ffmjaqjpwd0qm98f3fqp9d-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 130, in initialize
    self[k] = v
    ~~~~^^^
  File &quot;/nix/store/07r046dkm4ffmjaqjpwd0qm98f3fqp9d-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 62, in wrapper
    return func(self, key, value)
           ^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/07r046dkm4ffmjaqjpwd0qm98f3fqp9d-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 53, in wrapper
    return func(self, key, value)
           ^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/07r046dkm4ffmjaqjpwd0qm98f3fqp9d-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 84, in __setitem__
    value = self._update_functions[key](value)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/07r046dkm4ffmjaqjpwd0qm98f3fqp9d-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/__init__.py&quot;, line 73, in &lt;lambda&gt;
    callback=lambda i: compiler_registry[i](name=i))
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/07r046dkm4ffmjaqjpwd0qm98f3fqp9d-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/arch/compiler.py&quot;, line 195, in __init__
    super().__init__(**kwargs)
TypeError: GCCToolchain.__init__() missing 12 required positional arguments: &#x27;library_dirs&#x27;, &#x27;libraries&#x27;, &#x27;include_dirs&#x27;, &#x27;features&#x27;, &#x27;cc&#x27;, &#x27;ld&#x27;, &#x27;cflags&#x27;, &#x27;ldflags&#x27;, &#x27;defines&#x27;, &#x27;undefines&#x27;, &#x27;so_ext&#x27;, and &#x27;o_ext&#x27;</pre>

python313Packages.devito
<pre>    ~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/jq2dxgsb6d1cwd4p6k6jd6pgl2riipkh-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 224, in init_configuration
    configuration.initialize()
    ~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/jq2dxgsb6d1cwd4p6k6jd6pgl2riipkh-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 130, in initialize
    self[k] = v
    ~~~~^^^
  File &quot;/nix/store/jq2dxgsb6d1cwd4p6k6jd6pgl2riipkh-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 62, in wrapper
    return func(self, key, value)
  File &quot;/nix/store/jq2dxgsb6d1cwd4p6k6jd6pgl2riipkh-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 53, in wrapper
    return func(self, key, value)
  File &quot;/nix/store/jq2dxgsb6d1cwd4p6k6jd6pgl2riipkh-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 84, in __setitem__
    value = self._update_functions[key](value)
  File &quot;/nix/store/jq2dxgsb6d1cwd4p6k6jd6pgl2riipkh-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/__init__.py&quot;, line 73, in &lt;lambda&gt;
    callback=lambda i: compiler_registry[i](name=i))
                       ~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/nix/store/jq2dxgsb6d1cwd4p6k6jd6pgl2riipkh-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/arch/compiler.py&quot;, line 195, in __init__
    super().__init__(**kwargs)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
TypeError: GCCToolchain.__init__() missing 12 required positional arguments: &#x27;library_dirs&#x27;, &#x27;libraries&#x27;, &#x27;include_dirs&#x27;, &#x27;features&#x27;, &#x27;cc&#x27;, &#x27;ld&#x27;, &#x27;cflags&#x27;, &#x27;ldflags&#x27;, &#x27;defines&#x27;, &#x27;undefines&#x27;, &#x27;so_ext&#x27;, and &#x27;o_ext&#x27;</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.devito
- python312Packages.devito.dist
- python313Packages.devito
- python313Packages.devito.dist

---

Error logs: `x86_64-darwin`

python312Packages.devito
<pre>  File &quot;/nix/store/133p1vki2vhxrk7zcf88lfsihih4cs1a-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 224, in init_configuration
    configuration.initialize()
  File &quot;/nix/store/133p1vki2vhxrk7zcf88lfsihih4cs1a-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 130, in initialize
    self[k] = v
    ~~~~^^^
  File &quot;/nix/store/133p1vki2vhxrk7zcf88lfsihih4cs1a-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 62, in wrapper
    return func(self, key, value)
           ^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/133p1vki2vhxrk7zcf88lfsihih4cs1a-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 53, in wrapper
    return func(self, key, value)
           ^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/133p1vki2vhxrk7zcf88lfsihih4cs1a-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 84, in __setitem__
    value = self._update_functions[key](value)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/133p1vki2vhxrk7zcf88lfsihih4cs1a-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/__init__.py&quot;, line 73, in &lt;lambda&gt;
    callback=lambda i: compiler_registry[i](name=i))
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/133p1vki2vhxrk7zcf88lfsihih4cs1a-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/arch/compiler.py&quot;, line 195, in __init__
    super().__init__(**kwargs)
TypeError: GCCToolchain.__init__() missing 12 required positional arguments: &#x27;library_dirs&#x27;, &#x27;libraries&#x27;, &#x27;include_dirs&#x27;, &#x27;features&#x27;, &#x27;cc&#x27;, &#x27;ld&#x27;, &#x27;cflags&#x27;, &#x27;ldflags&#x27;, &#x27;defines&#x27;, &#x27;undefines&#x27;, &#x27;so_ext&#x27;, and &#x27;o_ext&#x27;</pre>

python313Packages.devito
<pre>    ~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/fpiqnkxzdp4apbjxpnn8lwlqb1zq0j18-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 224, in init_configuration
    configuration.initialize()
    ~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/fpiqnkxzdp4apbjxpnn8lwlqb1zq0j18-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 130, in initialize
    self[k] = v
    ~~~~^^^
  File &quot;/nix/store/fpiqnkxzdp4apbjxpnn8lwlqb1zq0j18-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 62, in wrapper
    return func(self, key, value)
  File &quot;/nix/store/fpiqnkxzdp4apbjxpnn8lwlqb1zq0j18-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 53, in wrapper
    return func(self, key, value)
  File &quot;/nix/store/fpiqnkxzdp4apbjxpnn8lwlqb1zq0j18-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 84, in __setitem__
    value = self._update_functions[key](value)
  File &quot;/nix/store/fpiqnkxzdp4apbjxpnn8lwlqb1zq0j18-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/__init__.py&quot;, line 73, in &lt;lambda&gt;
    callback=lambda i: compiler_registry[i](name=i))
                       ~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/nix/store/fpiqnkxzdp4apbjxpnn8lwlqb1zq0j18-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/arch/compiler.py&quot;, line 195, in __init__
    super().__init__(**kwargs)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
TypeError: GCCToolchain.__init__() missing 12 required positional arguments: &#x27;library_dirs&#x27;, &#x27;libraries&#x27;, &#x27;include_dirs&#x27;, &#x27;features&#x27;, &#x27;cc&#x27;, &#x27;ld&#x27;, &#x27;cflags&#x27;, &#x27;ldflags&#x27;, &#x27;defines&#x27;, &#x27;undefines&#x27;, &#x27;so_ext&#x27;, and &#x27;o_ext&#x27;</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.devito
- python312Packages.devito.dist
- python313Packages.devito
- python313Packages.devito.dist

---

Error logs: `aarch64-darwin`

python312Packages.devito
<pre>  File &quot;/nix/store/2qqya82yqv58f8vwqqf01vdja0ybpriw-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 224, in init_configuration
    configuration.initialize()
  File &quot;/nix/store/2qqya82yqv58f8vwqqf01vdja0ybpriw-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 130, in initialize
    self[k] = v
    ~~~~^^^
  File &quot;/nix/store/2qqya82yqv58f8vwqqf01vdja0ybpriw-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 62, in wrapper
    return func(self, key, value)
           ^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/2qqya82yqv58f8vwqqf01vdja0ybpriw-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 53, in wrapper
    return func(self, key, value)
           ^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/2qqya82yqv58f8vwqqf01vdja0ybpriw-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/parameters.py&quot;, line 84, in __setitem__
    value = self._update_functions[key](value)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/2qqya82yqv58f8vwqqf01vdja0ybpriw-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/__init__.py&quot;, line 73, in &lt;lambda&gt;
    callback=lambda i: compiler_registry[i](name=i))
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/2qqya82yqv58f8vwqqf01vdja0ybpriw-python3.12-devito-4.8.20/lib/python3.12/site-packages/devito/arch/compiler.py&quot;, line 195, in __init__
    super().__init__(**kwargs)
TypeError: GCCToolchain.__init__() missing 12 required positional arguments: &#x27;library_dirs&#x27;, &#x27;libraries&#x27;, &#x27;include_dirs&#x27;, &#x27;features&#x27;, &#x27;cc&#x27;, &#x27;ld&#x27;, &#x27;cflags&#x27;, &#x27;ldflags&#x27;, &#x27;defines&#x27;, &#x27;undefines&#x27;, &#x27;so_ext&#x27;, and &#x27;o_ext&#x27;</pre>

python313Packages.devito
<pre>    ~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/m2h7i2cma0r2gsbcc5kllvkh0dilzlzf-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 224, in init_configuration
    configuration.initialize()
    ~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/m2h7i2cma0r2gsbcc5kllvkh0dilzlzf-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 130, in initialize
    self[k] = v
    ~~~~^^^
  File &quot;/nix/store/m2h7i2cma0r2gsbcc5kllvkh0dilzlzf-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 62, in wrapper
    return func(self, key, value)
  File &quot;/nix/store/m2h7i2cma0r2gsbcc5kllvkh0dilzlzf-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 53, in wrapper
    return func(self, key, value)
  File &quot;/nix/store/m2h7i2cma0r2gsbcc5kllvkh0dilzlzf-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/parameters.py&quot;, line 84, in __setitem__
    value = self._update_functions[key](value)
  File &quot;/nix/store/m2h7i2cma0r2gsbcc5kllvkh0dilzlzf-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/__init__.py&quot;, line 73, in &lt;lambda&gt;
    callback=lambda i: compiler_registry[i](name=i))
                       ~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/nix/store/m2h7i2cma0r2gsbcc5kllvkh0dilzlzf-python3.13-devito-4.8.20/lib/python3.13/site-packages/devito/arch/compiler.py&quot;, line 195, in __init__
    super().__init__(**kwargs)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^
TypeError: GCCToolchain.__init__() missing 12 required positional arguments: &#x27;library_dirs&#x27;, &#x27;libraries&#x27;, &#x27;include_dirs&#x27;, &#x27;features&#x27;, &#x27;cc&#x27;, &#x27;ld&#x27;, &#x27;cflags&#x27;, &#x27;ldflags&#x27;, &#x27;defines&#x27;, &#x27;undefines&#x27;, &#x27;so_ext&#x27;, and &#x27;o_ext&#x27;</pre>
