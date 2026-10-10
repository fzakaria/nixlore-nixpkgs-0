From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: add voice support
Date: Sat, 10 Oct 2026 04:37:24 +0000
Message-ID: <566925.c6093834164@nixpkgs.nixlore.dev>
In-Reply-To: <566925@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925#issuecomment-6093834164
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566925 --tests`
Commit: `b4b6e13ea71fd932891c338999df15fbf226d195`

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- codex.tests.app-server-daemon
- codex.tests.voice-runtime

  :white_check_mark: 3 packages built:

- codex
- codex-acp
- t3code

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- codex.tests.app-server-daemon

  :x: 1 package failed to build:

- codex-acp

  :white_check_mark: 1 test built:

- codex.tests.voice-runtime

  :white_check_mark: 2 packages built:

- codex
- t3code

---

codex-acp
<pre> ❯ src/__tests__/CodexACPAgent/mcp-config-merge.test.ts:117:12
    115|             cwd: &quot;&quot;,
    116|             mcpServers: [conflictingMcp],
    117|         })).rejects.toMatchObject({
       |            ^
    118|             data: expect.stringContaining(&quot;url is not supported for st…
    119|         });

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[15/45]⎯

 Test Files  3 failed | 67 passed | 6 skipped (76)
      Tests  15 failed | 1069 passed | 33 skipped (1117)
   Start at  04:36:03
   Duration  79.49s (tests 94%, import 5%, transform 1%)

    Isolate  76 workers spawned · ~57ms startup each (spawn + environment, per file)
             at least ~4.26s faster with isolate: false — reuses workers across files instead of one per file

</pre>
