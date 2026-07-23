From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gnome2: drop package set
Date: Thu, 23 Jul 2026 15:49:38 +0000
Message-ID: <544888.c5060477913@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888#issuecomment-5060477913
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544888`
Commit: `c52817175e6b471ed8d61411e9a083b823ea6004`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- scap-security-guide

  :white_check_mark: 32 packages built:

- advi
- calf
- easyeffects
- electron-fiddle
- factor-lang (factor-lang-0_101, factorPackages-0_101.factor-lang, factorPackages.factor-lang)
- factor-lang-0_100 (factorPackages-0_100.factor-lang)
- factor-lang-0_99 (factorPackages-0_99.factor-lang)
- factorPackages-0_100.factor-minimal-gui
- factorPackages.factor-minimal-gui (factorPackages-0_101.factor-minimal-gui)
- factorPackages-0_99.factor-minimal-gui
- glsurf
- gnomeExtensions.easyeffects-preset-selector
- gtkglext
- gwyddion
- haskell.package-list
- heptagon
- industrializer
- jwm-settings-manager
- liquidsoap
- ocamlPackages.camlimages
- ocamlPackages.lablgtk
- ocamlPackages.zelus-gtk
- ocamlPackages_latest.camlimages
- ocamlPackages_latest.lablgtk
- ocamlPackages_latest.zelus-gtk
- openscap
- pcb
- prooftree
- proverifWithGui
- pulseeffects-legacy
- satysfi
- verifast

---

scap-security-guide
<pre>make[1]: *** [CMakeFiles/Makefile2:9353: anolis23/CMakeFiles/generate-internal-anolis23-sce-metadata.json.dir/all] Error 2
make[2]: *** [ocp4/CMakeFiles/generate-internal-ocp4-sce-metadata.json.dir/build.make:73: ocp4/checks/sce/metadata.json] Error 1
make[1]: *** [CMakeFiles/Makefile2:19129: ocp4/CMakeFiles/generate-internal-ocp4-sce-metadata.json.dir/all] Error 2
Traceback (most recent call last):
  File &quot;/build/source/build-scripts/build_sce.py&quot;, line 33, in &lt;module&gt;
    import ssg.build_sce
  File &quot;/build/source/ssg/build_sce.py&quot;, line 8, in &lt;module&gt;
    from .build_yaml import Rule, DocumentationNotComplete
  File &quot;/build/source/ssg/build_yaml.py&quot;, line 22, in &lt;module&gt;
    from .build_cpe import CPEALLogicalTest, CPEALCheckFactRef, ProductCPEs
  File &quot;/build/source/ssg/build_cpe.py&quot;, line 15, in &lt;module&gt;
    from .boolean_expression import Algebra, Symbol, Function
  File &quot;/build/source/ssg/boolean_expression.py&quot;, line 6, in &lt;module&gt;
    from ssg import requirement_specs
  File &quot;/build/source/ssg/requirement_specs.py&quot;, line 5, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;
make[2]: *** [ubuntu2404/CMakeFiles/generate-internal-ubuntu2404-sce-metadata.json.dir/build.make:73: ubuntu2404/checks/sce/metadata.json] Error 1
make[1]: *** [CMakeFiles/Makefile2:47421: ubuntu2404/CMakeFiles/generate-internal-ubuntu2404-sce-metadata.json.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

`scap-security-guide` is unrelated and failing due to the setuptools upgrade.
