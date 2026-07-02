From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 6.9.0 -> 6.19.0
Date: Thu, 02 Jul 2026 15:54:20 +0000
Message-ID: <525155.c4867674533@nixpkgs.nixlore.dev>
In-Reply-To: <525155@nixpkgs.nixlore.dev>
References: <525155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525155#issuecomment-4867674533
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525155`
Commit: `397159b772b3a64e9b2aaeab0288f6a0343dcff7`

---
### `aarch64-darwin`

  :x: 11 packages failed to build:

- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-pdf
- python313Packages.hf-gradio
- python313Packages.smolagents
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.hf-gradio
- python314Packages.smolagents
- rembg

---

python313Packages.gradio-client
<pre>/nix/store/1pmg7lfycf29d8wci78rw3404a6rh281-python3.13-gradio-sans-reverse-dependencies-6.19.0/lib/python3.13/site-packages/gradio/__init__.py:3: in &lt;module&gt;
    import gradio._simple_templates
/nix/store/1pmg7lfycf29d8wci78rw3404a6rh281-python3.13-gradio-sans-reverse-dependencies-6.19.0/lib/python3.13/site-packages/gradio/_simple_templates/__init__.py:1: in &lt;module&gt;
    from .simpledropdown import SimpleDropdown
/nix/store/1pmg7lfycf29d8wci78rw3404a6rh281-python3.13-gradio-sans-reverse-dependencies-6.19.0/lib/python3.13/site-packages/gradio/_simple_templates/simpledropdown.py:7: in &lt;module&gt;
    from gradio.components.base import Component, FormComponent
/nix/store/1pmg7lfycf29d8wci78rw3404a6rh281-python3.13-gradio-sans-reverse-dependencies-6.19.0/lib/python3.13/site-packages/gradio/components/__init__.py:1: in &lt;module&gt;
    from gradio.components.annotated_image import AnnotatedImage
/nix/store/1pmg7lfycf29d8wci78rw3404a6rh281-python3.13-gradio-sans-reverse-dependencies-6.19.0/lib/python3.13/site-packages/gradio/components/annotated_image.py:15: in &lt;module&gt;
    from gradio.components.base import Component
/nix/store/1pmg7lfycf29d8wci78rw3404a6rh281-python3.13-gradio-sans-reverse-dependencies-6.19.0/lib/python3.13/site-packages/gradio/components/base.py:19: in &lt;module&gt;
    from gradio.blocks import Block
/nix/store/1pmg7lfycf29d8wci78rw3404a6rh281-python3.13-gradio-sans-reverse-dependencies-6.19.0/lib/python3.13/site-packages/gradio/blocks.py:34: in &lt;module&gt;
    from gradio import (
/nix/store/1pmg7lfycf29d8wci78rw3404a6rh281-python3.13-gradio-sans-reverse-dependencies-6.19.0/lib/python3.13/site-packages/gradio/networking.py:16: in &lt;module&gt;
    from gradio.routes import App  # HACK: to avoid circular import # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/1pmg7lfycf29d8wci78rw3404a6rh281-python3.13-gradio-sans-reverse-dependencies-6.19.0/lib/python3.13/site-packages/gradio/routes.py:57: in &lt;module&gt;
    from hf_gradio.cli import _condense_info, generate_cli_snippet
E   ModuleNotFoundError: No module named &#x27;hf_gradio&#x27;</pre>

python314Packages.gradio-client
<pre>/nix/store/1hag3k9b0vsndfflh85lqm2yay4mzr93-python3.14-gradio-sans-reverse-dependencies-6.19.0/lib/python3.14/site-packages/gradio/__init__.py:3: in &lt;module&gt;
    import gradio._simple_templates
/nix/store/1hag3k9b0vsndfflh85lqm2yay4mzr93-python3.14-gradio-sans-reverse-dependencies-6.19.0/lib/python3.14/site-packages/gradio/_simple_templates/__init__.py:1: in &lt;module&gt;
    from .simpledropdown import SimpleDropdown
/nix/store/1hag3k9b0vsndfflh85lqm2yay4mzr93-python3.14-gradio-sans-reverse-dependencies-6.19.0/lib/python3.14/site-packages/gradio/_simple_templates/simpledropdown.py:7: in &lt;module&gt;
    from gradio.components.base import Component, FormComponent
/nix/store/1hag3k9b0vsndfflh85lqm2yay4mzr93-python3.14-gradio-sans-reverse-dependencies-6.19.0/lib/python3.14/site-packages/gradio/components/__init__.py:1: in &lt;module&gt;
    from gradio.components.annotated_image import AnnotatedImage
/nix/store/1hag3k9b0vsndfflh85lqm2yay4mzr93-python3.14-gradio-sans-reverse-dependencies-6.19.0/lib/python3.14/site-packages/gradio/components/annotated_image.py:15: in &lt;module&gt;
    from gradio.components.base import Component
/nix/store/1hag3k9b0vsndfflh85lqm2yay4mzr93-python3.14-gradio-sans-reverse-dependencies-6.19.0/lib/python3.14/site-packages/gradio/components/base.py:19: in &lt;module&gt;
    from gradio.blocks import Block
/nix/store/1hag3k9b0vsndfflh85lqm2yay4mzr93-python3.14-gradio-sans-reverse-dependencies-6.19.0/lib/python3.14/site-packages/gradio/blocks.py:34: in &lt;module&gt;
    from gradio import (
/nix/store/1hag3k9b0vsndfflh85lqm2yay4mzr93-python3.14-gradio-sans-reverse-dependencies-6.19.0/lib/python3.14/site-packages/gradio/networking.py:16: in &lt;module&gt;
    from gradio.routes import App  # HACK: to avoid circular import # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/1hag3k9b0vsndfflh85lqm2yay4mzr93-python3.14-gradio-sans-reverse-dependencies-6.19.0/lib/python3.14/site-packages/gradio/routes.py:57: in &lt;module&gt;
    from hf_gradio.cli import _condense_info, generate_cli_snippet
E   ModuleNotFoundError: No module named &#x27;hf_gradio&#x27;</pre>
