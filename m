From: "mkannwischer" <mkannwischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] update and fix `scipopt-*` packages
Date: Fri, 12 Dec 2025 14:49:41 +0000
Message-ID: <463827.c3646773323@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827#issuecomment-3646773323
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463827`
Commit: `e64706ccb1fc7b299a4a4f9f60f145bc27ce6c1e`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-zimpl

  :white_check_mark: 4 packages built:

- scipopt-papilo
- scipopt-scip
- scipopt-soplex
- scipopt-ug

---

Error logs: `aarch64-darwin`

scipopt-zimpl
<pre>Test e214.zpl (err) OK
Test e217.zpl (err) OK
Test e218.zpl (err) OK
Test e219.zpl (err) OK
Test e220.zpl (err) OK
Test e222_1.zpl (err) OK
Test e222_2.zpl (err) OK
Test e401.zpl (err) OK
Test e403.zpl (err) OK
Test e700_1.zpl (err) FAIL (ignored)
Test e700_2.zpl (err) FAIL (ignored)
Test e700_3.zpl (err) FAIL (ignored)
Test e701.zpl (err) FAIL (ignored)
Test e702_1.zpl (err) FAIL (ignored)
Test e702_2.zpl (err) FAIL (ignored)
Test e702_3.zpl (err) FAIL (ignored)
Test e800.zpl (err) FAIL (ignored)
Test e802.zpl (err) FAIL (ignored)
Test e900.zpl (err) OK
FAILURE! Only 197 of 198 tests passed</pre>
