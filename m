From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xlwt: 1.3.0-unstable-2018-09-16 -> 1.3.0
Date: Sun, 24 Aug 2025 14:23:58 +0000
Message-ID: <436156.c3218150535@nixpkgs.nixlore.dev>
In-Reply-To: <436156@nixpkgs.nixlore.dev>
References: <436156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436156#issuecomment-3218150535
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436156`
Commit: `84ec23ae2efbb0ee4665fd2d64ec49108df94c5d`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :x: 13 packages failed to build:

- glitchtip
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.pyexcel-ods
- python312Packages.pyexcel-ods.dist
- python312Packages.pyexcel-xls
- python312Packages.pyexcel-xls.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.pyexcel-ods
- python313Packages.pyexcel-ods.dist
- python313Packages.pyexcel-xls
- python313Packages.pyexcel-xls.dist

  :white_check_mark: 96 packages built:

- netbox (netbox_4_3)
- odoo
- odoo.dist
- odoo16
- odoo16.dist
- odoo17
- odoo17.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.canmatrix
- python312Packages.canmatrix.dist
- python312Packages.django-import-export
- python312Packages.django-import-export.dist
- python312Packages.django-tables2
- python312Packages.django-tables2.dist
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.pylint-django
- python312Packages.pylint-django.dist
- python312Packages.pytablewriter
- python312Packages.pytablewriter.dist
- python312Packages.pytest-md-report
- python312Packages.pytest-md-report.dist
- python312Packages.riscof
- python312Packages.riscof.dist
- python312Packages.riscv-isac
- python312Packages.riscv-isac.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python312Packages.xlwt
- python312Packages.xlwt.dist
- python313Packages.canmatrix
- python313Packages.canmatrix.dist
- python313Packages.django-import-export
- python313Packages.django-import-export.dist
- python313Packages.django-tables2
- python313Packages.django-tables2.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.pylint-django
- python313Packages.pylint-django.dist
- python313Packages.pytablewriter
- python313Packages.pytablewriter.dist
- python313Packages.pytest-md-report
- python313Packages.pytest-md-report.dist
- python313Packages.riscof
- python313Packages.riscof.dist
- python313Packages.riscv-isac
- python313Packages.riscv-isac.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.xlwt
- python313Packages.xlwt.dist
- tandoor-recipes
- visidata
- visidata.dist

---

Error logs: `x86_64-linux`

python312Packages.lm-eval
<pre>adding 'lm_eval/tasks/xwinograd/xwinograd_jp.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_pt.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_ru.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_zh.yaml'
adding 'lm_eval-0.4.9.1.dist-info/licenses/LICENSE.md'
adding 'lm_eval-0.4.9.1.dist-info/METADATA'
adding 'lm_eval-0.4.9.1.dist-info/WHEEL'
adding 'lm_eval-0.4.9.1.dist-info/entry_points.txt'
adding 'lm_eval-0.4.9.1.dist-info/top_level.txt'
adding 'lm_eval-0.4.9.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built lm_eval-0.4.9.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 40 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lm_eval-0.4.9.1-py3-none-any.whl
  - datasets<4.0,>=2.16.0 not satisfied by version 4.0.0</pre>

python312Packages.pyexcel-xls
<pre>patching file tests/test_stringio.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/test_stringio.py.rej
patching file tests/test_writer.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file tests/test_writer.py.rej
patching file tests/test_writer.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/test_writer.py.rej
The next patch would create the file pytest.ini,
which already exists!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored</pre>

python313Packages.lm-eval
<pre>adding 'lm_eval/tasks/xwinograd/xwinograd_jp.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_pt.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_ru.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_zh.yaml'
adding 'lm_eval-0.4.9.1.dist-info/licenses/LICENSE.md'
adding 'lm_eval-0.4.9.1.dist-info/METADATA'
adding 'lm_eval-0.4.9.1.dist-info/WHEEL'
adding 'lm_eval-0.4.9.1.dist-info/entry_points.txt'
adding 'lm_eval-0.4.9.1.dist-info/top_level.txt'
adding 'lm_eval-0.4.9.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built lm_eval-0.4.9.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 31 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lm_eval-0.4.9.1-py3-none-any.whl
  - datasets<4.0,>=2.16.0 not satisfied by version 4.0.0</pre>
