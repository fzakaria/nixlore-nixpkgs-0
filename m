From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] calibre: apply fix for CVE-2026-25731 and CVE-2026-25635
Date: Mon, 16 Feb 2026 21:28:37 +0000
Message-ID: <490749.r3810581863@nixpkgs.nixlore.dev>
In-Reply-To: <490749@nixpkgs.nixlore.dev>
References: <490749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490749#pullrequestreview-3810581863
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build failure, patches do not apply. Do we need (and can we?) to also backport the bump to 8.16?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490749`
Commit: `e8b3a89facd2c1bd2f59ec15b2f338a314373e1d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- calibre
- unbook

---

Error logs: `x86_64-linux`

calibre
<pre>patching file src/calibre/ebooks/conversion/plugins/epub_input.py
patching file src/calibre/utils/filenames.py
Hunk #1 succeeded at 642 (offset 11 lines).
applying patch /nix/store/xi7259rmj55viga6figw9ivfkh0k8nhb-CVE-2026-25636.2.patch
patching file src/calibre/ebooks/conversion/plugins/epub_input.py
applying patch /nix/store/nlvvq2r68m7jga3g24fq1id5psd7rlxc-CVE-2026-25731.patch
patching file COPYRIGHT
patching file pyproject.toml
Hunk #1 FAILED at 56.
Hunk #2 succeeded at 94 (offset -3 lines).
Hunk #3 succeeded at 141 (offset -3 lines).
Hunk #4 succeeded at 259 (offset -3 lines).
Hunk #5 succeeded at 274 (offset -3 lines).
1 out of 5 hunks FAILED -- saving rejects to file pyproject.toml.rej
patching file resources/templates/html_export_default.tmpl
patching file resources/templates/html_export_default_index.tmpl
patching file src/calibre/ebooks/conversion/plugins/html_output.py
patching file src/templite/__init__.py
patching file resources/templates/html_export_default.mustache
patching file resources/templates/html_export_default_index.mustache</pre>
