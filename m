From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 1.11.0 -> 1.12.0
Date: Mon, 26 Oct 2026 21:39:15 +0000
Message-ID: <579063.c6427975478@nixpkgs.nixlore.dev>
In-Reply-To: <579063@nixpkgs.nixlore.dev>
References: <579063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579063#issuecomment-6427975478
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579063 --additional-package outline.tests`
Commit: `c17fcd6a122f3391735a80921b882867352c2185`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- outline
- outline.tests.basic-functionality

---

outline
<pre>              ^

Error: Command failed: node_modules/.bin/swc ./server ./shared ./plugins -d ./build --extensions .ts,.tsx --ignore &quot;**/*.test.ts,**/*.test.tsx,**/__mocks__/**,plugins/*/client/**&quot; --quiet
/bin/sh: node_modules/.bin/swc: not found

    at genericNodeError (node:internal/errors:986:15)
    at wrappedFn (node:internal/errors:540:14)
    at ChildProcess.exithandler (node:child_process:417:12)
    at ChildProcess.emit (node:events:514:28)
    at maybeClose (node:internal/child_process:1141:16)
    at Socket.&lt;anonymous&gt; (node:internal/child_process:498:11)
    at Socket.emit (node:events:514:28)
    at Pipe.&lt;anonymous&gt; (node:net:362:12) {
  code: 127,
  killed: false,
  signal: null,
  cmd: &#x27;node_modules/.bin/swc ./server ./shared ./plugins -d ./build --extensions .ts,.tsx --ignore &quot;**/*.test.ts,**/*.test.tsx,**/__mocks__/**,plugins/*/client/**&quot; --quiet&#x27;
}

Node.js v24.21.0</pre>
