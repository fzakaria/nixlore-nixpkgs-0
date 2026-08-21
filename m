From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Zotero: 9.0.6 -> 10.0.0
Date: Fri, 21 Aug 2026 20:37:29 +0000
Message-ID: <555190.c5375141897@nixpkgs.nixlore.dev>
In-Reply-To: <555190@nixpkgs.nixlore.dev>
References: <555190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555190#issuecomment-5375141897
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555190`
Commit: `fb9dbfc9b63f0c1c5ef475b6e3b89ecd63c2be79`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- zotero

---

zotero
<pre>Success: [cleanup] 0 files processed [0.00ms]

Error: Error: Command failed: git rev-parse HEAD
/bin/sh: git: not found

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:417:12)
    at ChildProcess.emit (node:events:519:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.&lt;anonymous&gt; (node:internal/child_process:456:11)
    at Socket.emit (node:events:519:28)
    at Pipe.&lt;anonymous&gt; (node:net:347:12) {
  code: 127,
  killed: false,
  signal: null,
  cmd: &#x27;git rev-parse HEAD&#x27;,
  stdout: &#x27;&#x27;,
  stderr: &#x27;/bin/sh: git: not found\n&#x27;
}</pre>
