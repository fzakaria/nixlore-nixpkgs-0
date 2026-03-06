From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tesserocr: revert 2.8.0 -> 2.9.2, fix build
Date: Fri, 06 Mar 2026 14:25:13 +0000
Message-ID: <497237.c4012056308@nixpkgs.nixlore.dev>
In-Reply-To: <497237@nixpkgs.nixlore.dev>
References: <497237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497237#issuecomment-4012056308
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497237`
Commit: `4f950bd19fa7bdf53ad2aae084a5fd43bf513c3a`

---
### `x86_64-linux`

  :fast_forward: 22 packages marked as broken and skipped:

- docling
- docling-serve
- docling-serve.dist
- docling.dist
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-serve
- python313Packages.docling-serve.dist
- python313Packages.docling.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-jobkit.dist
- python314Packages.docling-mcp
- python314Packages.docling-mcp.dist
- python314Packages.docling-serve
- python314Packages.docling-serve.dist
- python314Packages.docling.dist

  :x: 3 packages failed to build:

- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 5 packages built:

- nixpkgs-manual
- python313Packages.tesserocr
- python313Packages.tesserocr.dist
- python314Packages.tesserocr
- python314Packages.tesserocr.dist

---

Error logs: `x86_64-linux`

weblate
<pre>File “/build/source/weblate/locale/vi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/django.po” is already compiled and up to date.

471 static files copied to &#x27;/nix/store/7lw5g739r2gkf217zaijy871slagjbfw-weblate-5.15.2-static&#x27;.
Compressing... done
Compressed 14 block(s) from 816 template(s) for 6 context(s).
/build/source/dist /build/source
Unpacking to: unpacked/weblate-5.15.2...OK
Repacking wheel as ./weblate-5.15.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 44 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weblate-5.15.2-py3-none-any.whl
  - dateparser&lt;1.3.0,&gt;=1.2.0 not satisfied by version 1.3.0
  - regex&lt;2026,&gt;=2024.11.6 not satisfied by version 2026.1.15</pre>

Weblate will be addressed in https://github.com/NixOS/nixpkgs/pull/491275
