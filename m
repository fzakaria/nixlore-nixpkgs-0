From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycrdt: 0.12.42 -> 0.12.43
Date: Thu, 06 Nov 2025 13:06:06 +0000
Message-ID: <459050.c3497182796@nixpkgs.nixlore.dev>
In-Reply-To: <459050@nixpkgs.nixlore.dev>
References: <459050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459050#issuecomment-3497182796
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459050`
Commit: `909ea46d37a483c80632a955abc20075dc500918`

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- lasuite-docs
- lasuite-docs.dist
- open-webui
- open-webui.dist
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.jupyter-ydoc
- python312Packages.jupyter-ydoc.dist
- python312Packages.pycrdt
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python312Packages.pycrdt.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python313Packages.pycrdt.dist

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- lasuite-docs
- lasuite-docs.dist
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.jupyter-ydoc
- python312Packages.jupyter-ydoc.dist
- python312Packages.pycrdt
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python312Packages.pycrdt.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python313Packages.pycrdt.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- lasuite-docs
- lasuite-docs.dist

  :white_check_mark: 20 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.jupyter-ydoc
- python312Packages.jupyter-ydoc.dist
- python312Packages.pycrdt
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python312Packages.pycrdt.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python313Packages.pycrdt.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- lasuite-docs
- lasuite-docs.dist

  :white_check_mark: 20 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.jupyter-ydoc
- python312Packages.jupyter-ydoc.dist
- python312Packages.pycrdt
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python312Packages.pycrdt.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python313Packages.pycrdt.dist

---

Error logs: `x86_64-darwin`

lasuite-docs
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/sr1ax1hhgga07m5d799x11mjkrs94q0z-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/builds/nix-890-965264637/source/src/backend/impress/settings.py&quot;, line 915, in &lt;module&gt;
    class Production(Base):
    ...&lt;74 lines&gt;...
        }
  File &quot;/nix/var/nix/builds/nix-890-965264637/source/src/backend/impress/settings.py&quot;, line 930, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

---

Error logs: `aarch64-darwin`

lasuite-docs
<pre>creating build/lib/demo/tests
copying demo/tests/__init__.py -&gt; build/lib/demo/tests
copying demo/tests/test_commands_create_demo.py -&gt; build/lib/demo/tests
creating build/lib/demo/management
copying demo/management/__init__.py -&gt; build/lib/demo/management
creating build/lib/demo/management/commands
copying demo/management/commands/createsuperuser.py -&gt; build/lib/demo/management/commands
copying demo/management/commands/__init__.py -&gt; build/lib/demo/management/commands
copying demo/management/commands/create_demo.py -&gt; build/lib/demo/management/commands
creating build/lib/core/templatetags
copying core/templatetags/__init__.py -&gt; build/lib/core/templatetags
copying core/templatetags/extra_tags.py -&gt; build/lib/core/templatetags
creating build/lib/core/migrations
copying core/migrations/0019_alter_user_language_default_to_null.py -&gt; build/lib/core/migrations
copying core/migrations/0020_remove_is_public_add_field_attachments_and_duplicated_from.py -&gt; build/lib/core/migrations
copying core/migrations/0006_add_user_full_name_and_short_name.py -&gt; build/lib/core/migrations
copying core/migrations/0009_add_document_favorite.py -&gt; build/lib/core/migrations
copying core/migrations/0017_add_fields_for_soft_delete.py -&gt; build/lib/core/migrations
copying core/migrations/0023_remove_document_is_public_and_more.py -&gt; build/lib/core/migrations
copying core/migratio</pre>
