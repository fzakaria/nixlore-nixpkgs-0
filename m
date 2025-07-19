From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinx-version-warning: Fix build with sphinx-prompt=1.10.0
Date: Sat, 19 Jul 2025 02:25:09 +0000
Message-ID: <426455.c3091405404@nixpkgs.nixlore.dev>
In-Reply-To: <426455@nixpkgs.nixlore.dev>
References: <426455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426455#issuecomment-3091405404
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#426455](https://github.com/NixOS/nixpkgs/pull/426455)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426455 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16382940517

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.sphinx-hoverxref
- python312Packages.sphinx-hoverxref.dist
- python312Packages.sphinx-hoverxref.doc
- python313Packages.sphinx-hoverxref
- python313Packages.sphinx-hoverxref.dist
- python313Packages.sphinx-hoverxref.doc

  :white_check_mark: 34 packages built:

- calibre-web
- calibre-web.dist
- incus
- incus-lts
- incus-lts.agent_loader
- incus-lts.doc
- incus.agent_loader
- incus.doc
- python312Packages.flask-dance
- python312Packages.flask-dance.dist
- python312Packages.pallets-sphinx-themes
- python312Packages.pallets-sphinx-themes.dist
- python312Packages.sphinx-notfound-page
- python312Packages.sphinx-notfound-page.dist
- python312Packages.sphinx-notfound-page.doc
- python312Packages.sphinx-prompt
- python312Packages.sphinx-prompt.dist
- python312Packages.sphinx-version-warning
- python312Packages.sphinx-version-warning.dist
- python312Packages.sphinx-version-warning.doc
- python313Packages.flask-dance
- python313Packages.flask-dance.dist
- python313Packages.pallets-sphinx-themes
- python313Packages.pallets-sphinx-themes.dist
- python313Packages.sphinx-notfound-page
- python313Packages.sphinx-notfound-page.dist
- python313Packages.sphinx-notfound-page.doc
- python313Packages.sphinx-prompt
- python313Packages.sphinx-prompt.dist
- python313Packages.sphinx-version-warning
- python313Packages.sphinx-version-warning.dist
- python313Packages.sphinx-version-warning.doc
- rocmPackages.rocm-docs-core (rocmPackages_6.rocm-docs-core)
- rocmPackages.rocm-docs-core.dist (rocmPackages_6.rocm-docs-core.dist)

---

Error logs: `x86_64-linux`

python312Packages.sphinx-hoverxref
<pre>    The above exception was the direct cause of the following exception:

    Traceback (most recent call last):
      File "/nix/store/a7890bv86dhldnilbf9ngypr4mf5mvgv-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/cmd/build.py", line 414, in build_main
        app = Sphinx(
              ^^^^^^^
      File "/nix/store/a7890bv86dhldnilbf9ngypr4mf5mvgv-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/application.py", line 291, in __init__
        self.setup_extension(extension)
      File "/nix/store/a7890bv86dhldnilbf9ngypr4mf5mvgv-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/application.py", line 489, in setup_extension
        self.registry.load_extension(self, extname)
      File "/nix/store/a7890bv86dhldnilbf9ngypr4mf5mvgv-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/registry.py", line 544, in load_extension
        raise ExtensionError(
    sphinx.errors.ExtensionError: Could not import extension sphinx-prompt (exception: No module named 'sphinx-prompt')

The full traceback has been saved in:
/build/sphinx-err-gzeyh4je.log

To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

python313Packages.sphinx-hoverxref
<pre>            exception_on_warning=args.exception_on_warning,
        )
      File "/nix/store/5y7rvip0lig9c2arw6p3k7wqwlccn7gn-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/application.py", line 291, in __init__
        self.setup_extension(extension)
        ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
      File "/nix/store/5y7rvip0lig9c2arw6p3k7wqwlccn7gn-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/application.py", line 489, in setup_extension
        self.registry.load_extension(self, extname)
        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
      File "/nix/store/5y7rvip0lig9c2arw6p3k7wqwlccn7gn-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/registry.py", line 544, in load_extension
        raise ExtensionError(
            __('Could not import extension %s') % extname, err
        ) from err
    sphinx.errors.ExtensionError: Could not import extension sphinx-prompt (exception: No module named 'sphinx-prompt')

The full traceback has been saved in:
/build/sphinx-err-7vthbx_v.log

To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python312Packages.sphinx-hoverxref
- python312Packages.sphinx-hoverxref.dist
- python312Packages.sphinx-hoverxref.doc
- python313Packages.sphinx-hoverxref
- python313Packages.sphinx-hoverxref.dist
- python313Packages.sphinx-hoverxref.doc

  :white_check_mark: 34 packages built:

- calibre-web
- calibre-web.dist
- incus
- incus-lts
- incus-lts.agent_loader
- incus-lts.doc
- incus.agent_loader
- incus.doc
- python312Packages.flask-dance
- python312Packages.flask-dance.dist
- python312Packages.pallets-sphinx-themes
- python312Packages.pallets-sphinx-themes.dist
- python312Packages.sphinx-notfound-page
- python312Packages.sphinx-notfound-page.dist
- python312Packages.sphinx-notfound-page.doc
- python312Packages.sphinx-prompt
- python312Packages.sphinx-prompt.dist
- python312Packages.sphinx-version-warning
- python312Packages.sphinx-version-warning.dist
- python312Packages.sphinx-version-warning.doc
- python313Packages.flask-dance
- python313Packages.flask-dance.dist
- python313Packages.pallets-sphinx-themes
- python313Packages.pallets-sphinx-themes.dist
- python313Packages.sphinx-notfound-page
- python313Packages.sphinx-notfound-page.dist
- python313Packages.sphinx-notfound-page.doc
- python313Packages.sphinx-prompt
- python313Packages.sphinx-prompt.dist
- python313Packages.sphinx-version-warning
- python313Packages.sphinx-version-warning.dist
- python313Packages.sphinx-version-warning.doc
- rocmPackages.rocm-docs-core (rocmPackages_6.rocm-docs-core)
- rocmPackages.rocm-docs-core.dist (rocmPackages_6.rocm-docs-core.dist)

---

Error logs: `aarch64-linux`

python312Packages.sphinx-hoverxref
<pre>    The above exception was the direct cause of the following exception:

    Traceback (most recent call last):
      File "/nix/store/ll30hcr5d9yfqpg08p0b247lfb3mv39s-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/cmd/build.py", line 414, in build_main
        app = Sphinx(
              ^^^^^^^
      File "/nix/store/ll30hcr5d9yfqpg08p0b247lfb3mv39s-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/application.py", line 291, in __init__
        self.setup_extension(extension)
      File "/nix/store/ll30hcr5d9yfqpg08p0b247lfb3mv39s-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/application.py", line 489, in setup_extension
        self.registry.load_extension(self, extname)
      File "/nix/store/ll30hcr5d9yfqpg08p0b247lfb3mv39s-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/registry.py", line 544, in load_extension
        raise ExtensionError(
    sphinx.errors.ExtensionError: Could not import extension sphinx-prompt (exception: No module named 'sphinx-prompt')

The full traceback has been saved in:
/build/sphinx-err-yb8ji06v.log

To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

python313Packages.sphinx-hoverxref
<pre>            exception_on_warning=args.exception_on_warning,
        )
      File "/nix/store/fyd8y5b6a3d43yzkpgnwl46f510k307y-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/application.py", line 291, in __init__
        self.setup_extension(extension)
        ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
      File "/nix/store/fyd8y5b6a3d43yzkpgnwl46f510k307y-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/application.py", line 489, in setup_extension
        self.registry.load_extension(self, extname)
        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
      File "/nix/store/fyd8y5b6a3d43yzkpgnwl46f510k307y-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/registry.py", line 544, in load_extension
        raise ExtensionError(
            __('Could not import extension %s') % extname, err
        ) from err
    sphinx.errors.ExtensionError: Could not import extension sphinx-prompt (exception: No module named 'sphinx-prompt')

The full traceback has been saved in:
/build/sphinx-err-8r2xx8ro.log

To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- python312Packages.sphinx-hoverxref
- python312Packages.sphinx-hoverxref.dist
- python312Packages.sphinx-hoverxref.doc
- python313Packages.sphinx-hoverxref
- python313Packages.sphinx-hoverxref.dist
- python313Packages.sphinx-hoverxref.doc

  :white_check_mark: 26 packages built:

- calibre-web
- calibre-web.dist
- python312Packages.flask-dance
- python312Packages.flask-dance.dist
- python312Packages.pallets-sphinx-themes
- python312Packages.pallets-sphinx-themes.dist
- python312Packages.sphinx-notfound-page
- python312Packages.sphinx-notfound-page.dist
- python312Packages.sphinx-notfound-page.doc
- python312Packages.sphinx-prompt
- python312Packages.sphinx-prompt.dist
- python312Packages.sphinx-version-warning
- python312Packages.sphinx-version-warning.dist
- python312Packages.sphinx-version-warning.doc
- python313Packages.flask-dance
- python313Packages.flask-dance.dist
- python313Packages.pallets-sphinx-themes
- python313Packages.pallets-sphinx-themes.dist
- python313Packages.sphinx-notfound-page
- python313Packages.sphinx-notfound-page.dist
- python313Packages.sphinx-notfound-page.doc
- python313Packages.sphinx-prompt
- python313Packages.sphinx-prompt.dist
- python313Packages.sphinx-version-warning
- python313Packages.sphinx-version-warning.dist
- python313Packages.sphinx-version-warning.doc

---

Error logs: `x86_64-darwin`

python312Packages.sphinx-hoverxref
<pre>    The above exception was the direct cause of the following exception:

    Traceback (most recent call last):
      File "/nix/store/lcagy565jh6a0x26v4civvry3iwggs5d-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/cmd/build.py", line 414, in build_main
        app = Sphinx(
              ^^^^^^^
      File "/nix/store/lcagy565jh6a0x26v4civvry3iwggs5d-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/application.py", line 291, in __init__
        self.setup_extension(extension)
      File "/nix/store/lcagy565jh6a0x26v4civvry3iwggs5d-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/application.py", line 489, in setup_extension
        self.registry.load_extension(self, extname)
      File "/nix/store/lcagy565jh6a0x26v4civvry3iwggs5d-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/registry.py", line 544, in load_extension
        raise ExtensionError(
    sphinx.errors.ExtensionError: Could not import extension sphinx-prompt (exception: No module named 'sphinx-prompt')

The full traceback has been saved in:
/nix/build/nix-build-python3.12-sphinx-hoverxref-1.3.0.drv-0/sphinx-err-ctkcwcll.log

To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

python313Packages.sphinx-hoverxref
<pre>            exception_on_warning=args.exception_on_warning,
        )
      File "/nix/store/riziqgxms1lqxyp2apzcyn0gxf3kjwgb-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/application.py", line 291, in __init__
        self.setup_extension(extension)
        ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
      File "/nix/store/riziqgxms1lqxyp2apzcyn0gxf3kjwgb-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/application.py", line 489, in setup_extension
        self.registry.load_extension(self, extname)
        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
      File "/nix/store/riziqgxms1lqxyp2apzcyn0gxf3kjwgb-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/registry.py", line 544, in load_extension
        raise ExtensionError(
            __('Could not import extension %s') % extname, err
        ) from err
    sphinx.errors.ExtensionError: Could not import extension sphinx-prompt (exception: No module named 'sphinx-prompt')

The full traceback has been saved in:
/nix/build/nix-build-python3.13-sphinx-hoverxref-1.3.0.drv-0/sphinx-err-92etqjn3.log

To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- calibre-web
- calibre-web.dist
- python312Packages.sphinx-hoverxref
- python312Packages.sphinx-hoverxref.dist
- python312Packages.sphinx-hoverxref.doc
- python313Packages.sphinx-hoverxref
- python313Packages.sphinx-hoverxref.dist
- python313Packages.sphinx-hoverxref.doc

  :white_check_mark: 24 packages built:

- python312Packages.flask-dance
- python312Packages.flask-dance.dist
- python312Packages.pallets-sphinx-themes
- python312Packages.pallets-sphinx-themes.dist
- python312Packages.sphinx-notfound-page
- python312Packages.sphinx-notfound-page.dist
- python312Packages.sphinx-notfound-page.doc
- python312Packages.sphinx-prompt
- python312Packages.sphinx-prompt.dist
- python312Packages.sphinx-version-warning
- python312Packages.sphinx-version-warning.dist
- python312Packages.sphinx-version-warning.doc
- python313Packages.flask-dance
- python313Packages.flask-dance.dist
- python313Packages.pallets-sphinx-themes
- python313Packages.pallets-sphinx-themes.dist
- python313Packages.sphinx-notfound-page
- python313Packages.sphinx-notfound-page.dist
- python313Packages.sphinx-notfound-page.doc
- python313Packages.sphinx-prompt
- python313Packages.sphinx-prompt.dist
- python313Packages.sphinx-version-warning
- python313Packages.sphinx-version-warning.dist
- python313Packages.sphinx-version-warning.doc

---

Error logs: `aarch64-darwin`

python312Packages.sphinx-hoverxref
<pre>    The above exception was the direct cause of the following exception:

    Traceback (most recent call last):
      File "/nix/store/dcm2chdy7g77nkknirp6kbzrzspqn47s-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/cmd/build.py", line 414, in build_main
        app = Sphinx(
              ^^^^^^^
      File "/nix/store/dcm2chdy7g77nkknirp6kbzrzspqn47s-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/application.py", line 291, in __init__
        self.setup_extension(extension)
      File "/nix/store/dcm2chdy7g77nkknirp6kbzrzspqn47s-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/application.py", line 489, in setup_extension
        self.registry.load_extension(self, extname)
      File "/nix/store/dcm2chdy7g77nkknirp6kbzrzspqn47s-python3.12-sphinx-8.2.3/lib/python3.12/site-packages/sphinx/registry.py", line 544, in load_extension
        raise ExtensionError(
    sphinx.errors.ExtensionError: Could not import extension sphinx-prompt (exception: No module named 'sphinx-prompt')

The full traceback has been saved in:
/nix/build/nix-build-python3.12-sphinx-hoverxref-1.3.0.drv-0/sphinx-err-wx6ux4uk.log

To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

python313Packages.sphinx-hoverxref
<pre>            exception_on_warning=args.exception_on_warning,
        )
      File "/nix/store/gwk6xwhxilvv6gzhmr1fcr6z9yp1ljx5-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/application.py", line 291, in __init__
        self.setup_extension(extension)
        ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
      File "/nix/store/gwk6xwhxilvv6gzhmr1fcr6z9yp1ljx5-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/application.py", line 489, in setup_extension
        self.registry.load_extension(self, extname)
        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
      File "/nix/store/gwk6xwhxilvv6gzhmr1fcr6z9yp1ljx5-python3.13-sphinx-8.2.3/lib/python3.13/site-packages/sphinx/registry.py", line 544, in load_extension
        raise ExtensionError(
            __('Could not import extension %s') % extname, err
        ) from err
    sphinx.errors.ExtensionError: Could not import extension sphinx-prompt (exception: No module named 'sphinx-prompt')

The full traceback has been saved in:
/nix/build/nix-build-python3.13-sphinx-hoverxref-1.3.0.drv-0/sphinx-err-3zo6uv3i.log

To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>
