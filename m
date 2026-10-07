From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: add voice support
Date: Wed, 07 Oct 2026 06:28:45 +0000
Message-ID: <566925.c6032339861@nixpkgs.nixlore.dev>
In-Reply-To: <566925@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925#issuecomment-6032339861
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566925`
Commit: `d1f1fe4ca27ce4e9a2ebf4feb70ced1b187abd21`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- codex
- codex-acp
- t3code

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- codex
- codex-acp
- t3code

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- codex-acp

  :white_check_mark: 2 packages built:

- codex
- t3code

---

codex-acp
<pre>    3456|                 const detail = stderr ? `:\n${stderr}` : &quot;&quot;;
    3457|                 throw new RequestError(requestErrorCode, `Codex proces…
       |                       ^
    3458|             }
    3459|             throw err;
 ❯ CodexAcpServer.initialize src/CodexAcpServer.ts:372:9
 ❯ src/__tests__/CodexACPAgent/mcp-session.test.ts:18:9

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[15/45]⎯

 Test Files  3 failed | 67 passed | 6 skipped (76)
      Tests  15 failed | 1069 passed | 33 skipped (1117)
   Start at  05:14:38
   Duration  48.93s (tests 78%, import 17%, transform 4%, worker 1%)

    Isolate  76 workers spawned · ~93ms startup each (spawn + environment, per file)
             at least ~7.01s faster with isolate: false — reuses workers across files instead of one per file

</pre>
