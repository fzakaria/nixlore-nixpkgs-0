From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: 8.3.593 -> 8.3.597
Date: Thu, 29 Jan 2026 12:48:49 +0000
Message-ID: <485002.c3817485369@nixpkgs.nixlore.dev>
In-Reply-To: <485002@nixpkgs.nixlore.dev>
References: <485002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485002#issuecomment-3817485369
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#485002](https://github.com/NixOS/nixpkgs/pull/485002)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485002`
Commit: [`54a4498e729f844eae624497f05d8985e320ddb1`](https://github.com/NixOS/nixpkgs/commit/54a4498e729f844eae624497f05d8985e320ddb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54a4498e729f844eae624497f05d8985e320ddb1..pull/485002/head))
Merge: [`63b53f8080971fb513237931f683f0abc54197ff`](https://github.com/NixOS/nixpkgs/commit/63b53f8080971fb513237931f683f0abc54197ff)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/21474323852

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- librelane
- librelane.dist
- magic-vlsi

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- librelane
- librelane.dist
- magic-vlsi

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- magic-vlsi

---

Error logs: `x86_64-darwin`

magic-vlsi
<pre> 1309 |                     if (inputLine[0] != &#x27;\0&#x27;) MacroDefine(DBWclientID, (int)&#x27;.&#x27;,
      |                                                          ^
txCommands.c:1341:16: warning: passing arguments to &#x27;DQPushRear&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1341 |             DQPushRear(queue, (ClientData) cmd);
      |                       ^
txCommands.c:1526:29: warning: passing arguments to &#x27;WindSendCommand&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1526 |     result = WindSendCommand((MagWindow *)clientData, tclcmd, quiet);
      |                             ^
txCommands.c:1780:11: warning: passing arguments to &#x27;DQInit&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1780 |     DQInit(&amp;txInputEvents, 4);
      |           ^
txCommands.c:1781:11: warning: passing arguments to &#x27;DQInit&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1781 |     DQInit(&amp;txFreeEvents, 4);
      |           ^
txCommands.c:1782:11: warning: passing arguments to &#x27;DQInit&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1782 |     DQInit(&amp;txFreeCommands, 4);
      |           ^
21 warnings generated.
make[1]: Leaving directory &#x27;/nix/build/nix-11418-193370858/source/textio&#x27;
make: *** [Makefile:59: textio/libtextio.o] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- magic-vlsi

---

Error logs: `aarch64-darwin`

magic-vlsi
<pre> 1309 |                     if (inputLine[0] != &#x27;\0&#x27;) MacroDefine(DBWclientID, (int)&#x27;.&#x27;,
      |                                                          ^
txCommands.c:1341:16: warning: passing arguments to &#x27;DQPushRear&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1341 |             DQPushRear(queue, (ClientData) cmd);
      |                       ^
txCommands.c:1526:29: warning: passing arguments to &#x27;WindSendCommand&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1526 |     result = WindSendCommand((MagWindow *)clientData, tclcmd, quiet);
      |                             ^
txCommands.c:1780:11: warning: passing arguments to &#x27;DQInit&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1780 |     DQInit(&amp;txInputEvents, 4);
      |           ^
txCommands.c:1781:11: warning: passing arguments to &#x27;DQInit&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1781 |     DQInit(&amp;txFreeEvents, 4);
      |           ^
txCommands.c:1782:11: warning: passing arguments to &#x27;DQInit&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1782 |     DQInit(&amp;txFreeCommands, 4);
      |           ^
21 warnings generated.
make[1]: Leaving directory &#x27;/nix/build/nix-6627-1952174478/source/textio&#x27;
make: *** [Makefile:59: textio/libtextio.o] Error 2</pre>
