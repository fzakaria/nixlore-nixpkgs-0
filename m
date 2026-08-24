From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Mon, 24 Aug 2026 02:12:48 +0000
Message-ID: <513864.c5389929024@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5389929024
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513864 --include-pr 555909 --additional-package paperless-ngx.tests --additional-package pdfium.tests --additional-package python314Packages.pypdfium2.tests`
Commit: `a271045f0ba3cf677341a76e7d9e8f4bb952f2d2`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 6 tests built:

- paperless-ngx.tests.paperless
- pdfium.tests.clang
- pdfium.tests.cross
- pdfium.tests.integration
- pdfium.tests.pypdfium2 (python314Packages.pypdfium2)
- python314Packages.pypdfium2.tests.cross

  :white_check_mark: 59 packages built:

- adscan
- alpaca
- bluebubbles
- butterfly
- convertx
- crewai
- docling
- docling-serve
- docuseal
- markitdown
- markitdown-mcp
- megacmd
- nixpkgs-manual
- ocrmypdf
- open-webui
- paperless-ngx
- pdfding
- pdfium
- python313Packages.camelot
- python313Packages.crewai
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.llama-index-readers-docling
- python313Packages.markitdown
- python313Packages.ocrmypdf
- python313Packages.opensfm
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.crewai
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.opensfm
- python314Packages.pdfplumber
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- saber
- scantpaper
- stump
- tocpdf
- tts-mod-vault
- unstructured-api

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- paperless-ngx.tests.paperless
- python314Packages.pypdfium2.tests.cross

  :white_check_mark: 2 tests built:

- pdfium.tests.integration
- pdfium.tests.pypdfium2 (python314Packages.pypdfium2)

  :white_check_mark: 41 packages built:

- docling
- markitdown
- markitdown-mcp
- megacmd
- nixpkgs-manual
- ocrmypdf
- open-webui
- paperless-ngx
- pdfding
- pdfium
- python313Packages.camelot
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.llama-index-readers-docling
- python313Packages.markitdown
- python313Packages.ocrmypdf
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.pdfplumber
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api

---

paperless-ngx.tests.paperless
<pre>Machine state will be reset. To keep it, pass --keep-machine-state
start all VLans
(finished: start all VLans, in 0.24 seconds)
Test will time out and terminate in 3600.0 seconds
run the VM test script
additionally exposed symbols:
    postgres, simple,
    vlan1,
    start_all, test_script, machines, machines_qemu, machines_nspawn, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, BaseMachine, QemuMachine, NspawnMachine, t, debug, dump_machine_ssh
simple: waiting for unit paperless-consumer.service
simple: waiting for the VM to finish booting
simple: starting vm
timeout reached; test terminating...
Terminated: 15             /nix/store/vai8hwl403j5qrr167kaqzl60x51ygyq-nixos-test-driver-paperless/bin/nixos-test-driver -o $out</pre>
