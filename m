From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash-language-server: 5.6.0 -> 5.8.0
Date: Thu, 17 Sep 2026 11:13:31 +0000
Message-ID: <564172.c5713413887@nixpkgs.nixlore.dev>
In-Reply-To: <564172@nixpkgs.nixlore.dev>
References: <564172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564172#issuecomment-5713413887
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564172`
Commit: `44e350d825f7ad994e7f0772409472c3d10477c2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- bash-language-server

---

bash-language-server
<pre>$ tsc -b &amp;&amp; cp server/src/get-options.sh server/out/ server
vscode-client/src/extension.ts:4:45 - error TS2307: Cannot find module &#x27;vscode&#x27; or its corresponding type declarations.

4 import { ExtensionContext, workspace } from &#x27;vscode&#x27;
                                              ~~~~~~~~

vscode-client/src/extension.ts:10:8 - error TS2307: Cannot find module &#x27;vscode-languageclient/node&#x27; or its corresponding type declarations.

10 } from &#x27;vscode-languageclient/node&#x27;
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~

vscode-client/src/server.ts:1:32 - error TS2307: Cannot find module &#x27;bash-language-server&#x27; or its corresponding type declarations.

1 import BashLanguageServer from &#x27;bash-language-server&#x27;
                                 ~~~~~~~~~~~~~~~~~~~~~~

Found 3 errors.

[ELIFECYCLE] Command failed with exit code 2.</pre>
