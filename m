From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feh: 3.11.4 -> 3.12.1
Date: Thu, 09 Apr 2026 16:09:31 +0000
Message-ID: <508353.c4215698819@nixpkgs.nixlore.dev>
In-Reply-To: <508353@nixpkgs.nixlore.dev>
References: <508353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508353#issuecomment-4215698819
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508353`
Commit: [`d46b5f7687b1c5e408d458e6eac45cc4689b3f68`](https://github.com/NixOS/nixpkgs/commit/d46b5f7687b1c5e408d458e6eac45cc4689b3f68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d46b5f7687b1c5e408d458e6eac45cc4689b3f68..pull/508353/head))
Merge: [`f21022c151c02fcd3dd18319649f438b9da79cfd`](https://github.com/NixOS/nixpkgs/commit/f21022c151c02fcd3dd18319649f438b9da79cfd)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/24200196275

---
### `x86_64-linux`

  :white_check_mark: 19 packages built:

- farge
- feh
- feh.doc
- feh.man
- multilockscreen
- python313Packages.kde-material-you-colors
- python313Packages.kde-material-you-colors.dist
- python313Packages.pywal16
- python313Packages.pywal16.dist
- python314Packages.kde-material-you-colors
- python314Packages.kde-material-you-colors.dist
- python314Packages.pywal16
- python314Packages.pywal16.dist
- resnap
- screenconfig
- screenconfig.dist
- stylish
- wpgtk
- wpgtk.dist

---
### `aarch64-linux`

  :white_check_mark: 19 packages built:

- farge
- feh
- feh.doc
- feh.man
- multilockscreen
- python313Packages.kde-material-you-colors
- python313Packages.kde-material-you-colors.dist
- python313Packages.pywal16
- python313Packages.pywal16.dist
- python314Packages.kde-material-you-colors
- python314Packages.kde-material-you-colors.dist
- python314Packages.pywal16
- python314Packages.pywal16.dist
- resnap
- screenconfig
- screenconfig.dist
- stylish
- wpgtk
- wpgtk.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.kde-material-you-colors
- python313Packages.kde-material-you-colors.dist
- python313Packages.pywal16
- python313Packages.pywal16.dist

  :white_check_mark: 9 packages built:

- feh
- feh.doc
- feh.man
- python314Packages.kde-material-you-colors
- python314Packages.kde-material-you-colors.dist
- python314Packages.pywal16
- python314Packages.pywal16.dist
- resnap
- stylish

---

Error logs: `x86_64-darwin`

python313Packages.pywal16
<pre>
tests/test_util.py:46:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

data = {&#x27;alpha&#x27;: &#x27;100&#x27;, &#x27;colors&#x27;: {&#x27;color0&#x27;: &#x27;#1F211E&#x27;, &#x27;color1&#x27;: &#x27;#4B7A85&#x27;, &#x27;color10&#x27;: &#x27;#CC6A93&#x27;, &#x27;color11&#x27;: &#x27;#5C9894&#x27;, ...}, &#x27;special&#x27;: {&#x27;background&#x27;: &#x27;#1F211E&#x27;, &#x27;cursor&#x27;: &#x27;#F5F1F4&#x27;, &#x27;foreground&#x27;: &#x27;#F5F1F4&#x27;}, &#x27;wallpaper&#x27;: &#x27;5.png&#x27;}
export_file = &#x27;/tmp/test_file.json&#x27;

    def save_file_json(data, export_file):
        &quot;&quot;&quot;Write data to a json file.&quot;&quot;&quot;
        create_dir(os.path.dirname(export_file))

&gt;       with open(export_file, &quot;w&quot;) as file:
             ^^^^^^^^^^^^^^^^^^^^^^
E       PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_file.json&#x27;

pywal/util.py:252: PermissionError
=========================== short test summary info ============================
FAILED tests/test_export.py::TestExportColors::test_all_templates - shutil.Error: [(&#x27;pywal/templates/colors-foot.ini&#x27;, &#x27;/tmp/wal/colors-foot.in...
FAILED tests/test_util.py::TestUtil::test_save_file_json - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_file.json&#x27;
======================== 2 failed, 35 passed in 12.16s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python314Packages.kde-material-you-colors
- python314Packages.kde-material-you-colors.dist
- python314Packages.pywal16
- python314Packages.pywal16.dist

  :white_check_mark: 9 packages built:

- feh
- feh.doc
- feh.man
- python313Packages.kde-material-you-colors
- python313Packages.kde-material-you-colors.dist
- python313Packages.pywal16
- python313Packages.pywal16.dist
- resnap
- stylish

---

Error logs: `aarch64-darwin`

python314Packages.pywal16
<pre>
tests/test_util.py:46:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

data = {&#x27;alpha&#x27;: &#x27;100&#x27;, &#x27;colors&#x27;: {&#x27;color0&#x27;: &#x27;#1F211E&#x27;, &#x27;color1&#x27;: &#x27;#4B7A85&#x27;, &#x27;color10&#x27;: &#x27;#CC6A93&#x27;, &#x27;color11&#x27;: &#x27;#5C9894&#x27;, ...}, &#x27;special&#x27;: {&#x27;background&#x27;: &#x27;#1F211E&#x27;, &#x27;cursor&#x27;: &#x27;#F5F1F4&#x27;, &#x27;foreground&#x27;: &#x27;#F5F1F4&#x27;}, &#x27;wallpaper&#x27;: &#x27;5.png&#x27;}
export_file = &#x27;/tmp/test_file.json&#x27;

    def save_file_json(data, export_file):
        &quot;&quot;&quot;Write data to a json file.&quot;&quot;&quot;
        create_dir(os.path.dirname(export_file))

&gt;       with open(export_file, &quot;w&quot;) as file:
             ^^^^^^^^^^^^^^^^^^^^^^
E       PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_file.json&#x27;

pywal/util.py:252: PermissionError
=========================== short test summary info ============================
FAILED tests/test_export.py::TestExportColors::test_all_templates - shutil.Error: [(&#x27;pywal/templates/colors-foot.ini&#x27;, &#x27;/tmp/wal/colors-foot.in...
FAILED tests/test_util.py::TestUtil::test_save_file_json - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_file.json&#x27;
========================= 2 failed, 35 passed in 0.40s =========================</pre>
