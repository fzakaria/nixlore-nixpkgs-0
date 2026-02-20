From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.nose2: fix build
Date: Fri, 20 Feb 2026 09:34:33 +0000
Message-ID: <492279.c3932669390@nixpkgs.nixlore.dev>
In-Reply-To: <492279@nixpkgs.nixlore.dev>
References: <492279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492279#issuecomment-3932669390
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure the failures are unrelated.

## `nixpkgs-review` result for [#492279](https://github.com/NixOS/nixpkgs/pull/492279)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492279`
Commit: [`1f9a42d62f700bb9e9e463728fac34e2295b2638`](https://github.com/NixOS/nixpkgs/commit/1f9a42d62f700bb9e9e463728fac34e2295b2638) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f9a42d62f700bb9e9e463728fac34e2295b2638..pull/492279/head))
Merge: [`bb355353dfbf9c52fdefd41df5145bca6d205a13`](https://github.com/NixOS/nixpkgs/commit/bb355353dfbf9c52fdefd41df5145bca6d205a13)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/22204175280

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- blivet-gui
- blivet-gui.dist
- python313Packages.blivet
- python313Packages.blivet.dist
- python314Packages.blivet
- python314Packages.blivet.dist
- python314Packages.dataclass-factory
- python314Packages.dataclass-factory.dist
- python314Packages.nipap
- python314Packages.nipap.dist

  :white_check_mark: 89 packages built:

- checkov
- checkov.dist
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- gnomeExtensions.freon
- google-guest-agent
- google-guest-configs
- lxd-image-server
- lxd-image-server.dist
- napalm
- napalm.dist
- nipap (python313Packages.nipap)
- nipap-www
- nipap-www.dist
- nipap.dist (python313Packages.nipap.dist)
- nvme-cli
- nvmet-cli
- nvmet-cli.dist
- peering-manager
- pyrosimple
- pyrosimple.dist
- python313Packages.dataclass-factory
- python313Packages.dataclass-factory.dist
- python313Packages.dpath
- python313Packages.dpath.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.flask-xml-rpc-re
- python313Packages.flask-xml-rpc-re.dist
- python313Packages.inotify
- python313Packages.inotify.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.nose2
- python313Packages.nose2.dist
- python313Packages.setuptools-dso
- python313Packages.setuptools-dso.dist
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- snakemake.dist (python313Packages.snakemake.dist)
- python313Packages.tilequant
- python313Packages.tilequant.dist
- python313Packages.yte
- python313Packages.yte.dist
- python314Packages.dpath
- python314Packages.dpath.dist
- python314Packages.flask-xml-rpc-re
- python314Packages.flask-xml-rpc-re.dist
- python314Packages.inotify
- python314Packages.inotify.dist
- python314Packages.junos-eznc
- python314Packages.junos-eznc.dist
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-hp-procurve.dist
- python314Packages.napalm-ros
- python314Packages.napalm-ros.dist
- python314Packages.napalm.dist
- python314Packages.nose2
- python314Packages.nose2.dist
- python314Packages.setuptools-dso
- python314Packages.setuptools-dso.dist
- python314Packages.tilequant
- python314Packages.tilequant.dist
- python314Packages.yte
- python314Packages.yte.dist
- skytemple
- skytemple.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python314Packages.dataclass-factory
<pre>           ~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/build/source/dataclass_factory/factory.py&quot;, line 46, in parser
    return self.factory._parser_with_stack(class_, self)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;/build/source/dataclass_factory/factory.py&quot;, line 134, in _parser_with_stack
    schema.parser = create_parser(stacked_factory, schema, self.debug_path, class_)
                    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/dataclass_factory/parsers.py&quot;, line 320, in create_parser
    parser = create_parser_impl(factory, schema, debug_path, cls)
  File &quot;/build/source/dataclass_factory/parsers.py&quot;, line 337, in create_parser_impl
    cls = fix_generic_alias(cls)
  File &quot;/build/source/dataclass_factory/generics.py&quot;, line 93, in fix_generic_alias
    args = dict(zip(origin.__parameters__, type_.__args__))
                ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: &#x27;getset_descriptor&#x27; object is not iterable

----------------------------------------------------------------------
Ran 157 tests in 0.133s

FAILED (errors=32)</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.dataclass-factory
- python314Packages.dataclass-factory.dist
- python314Packages.nipap
- python314Packages.nipap.dist

  :white_check_mark: 87 packages built:

- checkov
- checkov.dist
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- gnomeExtensions.freon
- google-guest-agent
- google-guest-configs
- lxd-image-server
- lxd-image-server.dist
- napalm
- napalm.dist
- nipap (python313Packages.nipap)
- nipap-www
- nipap-www.dist
- nipap.dist (python313Packages.nipap.dist)
- nvme-cli
- nvmet-cli
- nvmet-cli.dist
- peering-manager
- pyrosimple
- pyrosimple.dist
- python313Packages.dataclass-factory
- python313Packages.dataclass-factory.dist
- python313Packages.dpath
- python313Packages.dpath.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.flask-xml-rpc-re
- python313Packages.flask-xml-rpc-re.dist
- python313Packages.inotify
- python313Packages.inotify.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.nose2
- python313Packages.nose2.dist
- python313Packages.setuptools-dso
- python313Packages.setuptools-dso.dist
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- snakemake.dist (python313Packages.snakemake.dist)
- python313Packages.tilequant
- python313Packages.tilequant.dist
- python313Packages.yte
- python313Packages.yte.dist
- python314Packages.dpath
- python314Packages.dpath.dist
- python314Packages.flask-xml-rpc-re
- python314Packages.flask-xml-rpc-re.dist
- python314Packages.inotify
- python314Packages.inotify.dist
- python314Packages.junos-eznc
- python314Packages.junos-eznc.dist
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-hp-procurve.dist
- python314Packages.napalm-ros
- python314Packages.napalm-ros.dist
- python314Packages.napalm.dist
- python314Packages.nose2
- python314Packages.nose2.dist
- python314Packages.setuptools-dso
- python314Packages.setuptools-dso.dist
- python314Packages.tilequant
- python314Packages.tilequant.dist
- python314Packages.yte
- python314Packages.yte.dist
- skytemple
- skytemple.dist

---

Error logs: `aarch64-linux`

python314Packages.dataclass-factory
<pre>           ~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/build/source/dataclass_factory/factory.py&quot;, line 46, in parser
    return self.factory._parser_with_stack(class_, self)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;/build/source/dataclass_factory/factory.py&quot;, line 134, in _parser_with_stack
    schema.parser = create_parser(stacked_factory, schema, self.debug_path, class_)
                    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/dataclass_factory/parsers.py&quot;, line 320, in create_parser
    parser = create_parser_impl(factory, schema, debug_path, cls)
  File &quot;/build/source/dataclass_factory/parsers.py&quot;, line 337, in create_parser_impl
    cls = fix_generic_alias(cls)
  File &quot;/build/source/dataclass_factory/generics.py&quot;, line 93, in fix_generic_alias
    args = dict(zip(origin.__parameters__, type_.__args__))
                ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: &#x27;getset_descriptor&#x27; object is not iterable

----------------------------------------------------------------------
Ran 157 tests in 0.146s

FAILED (errors=32)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python314Packages.dataclass-factory
- python314Packages.dataclass-factory.dist
- python314Packages.nipap
- python314Packages.nipap.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 64 packages built:

- checkov
- checkov.dist
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- napalm
- napalm.dist
- nipap (python313Packages.nipap)
- nipap-www
- nipap-www.dist
- nipap.dist (python313Packages.nipap.dist)
- python313Packages.dataclass-factory
- python313Packages.dataclass-factory.dist
- python313Packages.dpath
- python313Packages.dpath.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.flask-xml-rpc-re
- python313Packages.flask-xml-rpc-re.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm.dist
- python313Packages.nose2
- python313Packages.nose2.dist
- python313Packages.setuptools-dso
- python313Packages.setuptools-dso.dist
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- snakemake.dist (python313Packages.snakemake.dist)
- python313Packages.tilequant
- python313Packages.tilequant.dist
- python313Packages.yte
- python313Packages.yte.dist
- python314Packages.dpath
- python314Packages.dpath.dist
- python314Packages.flask-xml-rpc-re
- python314Packages.flask-xml-rpc-re.dist
- python314Packages.junos-eznc
- python314Packages.junos-eznc.dist
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-hp-procurve.dist
- python314Packages.napalm.dist
- python314Packages.nose2
- python314Packages.nose2.dist
- python314Packages.setuptools-dso
- python314Packages.setuptools-dso.dist
- python314Packages.tilequant
- python314Packages.tilequant.dist
- python314Packages.yte
- python314Packages.yte.dist

---

Error logs: `aarch64-darwin`

python314Packages.dataclass-factory
<pre>           ~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/nix/build/nix-4372-3712742904/source/dataclass_factory/factory.py&quot;, line 46, in parser
    return self.factory._parser_with_stack(class_, self)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-4372-3712742904/source/dataclass_factory/factory.py&quot;, line 134, in _parser_with_stack
    schema.parser = create_parser(stacked_factory, schema, self.debug_path, class_)
                    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-4372-3712742904/source/dataclass_factory/parsers.py&quot;, line 320, in create_parser
    parser = create_parser_impl(factory, schema, debug_path, cls)
  File &quot;/nix/build/nix-4372-3712742904/source/dataclass_factory/parsers.py&quot;, line 337, in create_parser_impl
    cls = fix_generic_alias(cls)
  File &quot;/nix/build/nix-4372-3712742904/source/dataclass_factory/generics.py&quot;, line 93, in fix_generic_alias
    args = dict(zip(origin.__parameters__, type_.__args__))
                ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: &#x27;getset_descriptor&#x27; object is not iterable

----------------------------------------------------------------------
Ran 157 tests in 0.061s

FAILED (errors=32)</pre>
