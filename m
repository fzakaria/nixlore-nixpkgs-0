From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.161.0 -> 0.162.0
Date: Thu, 08 Oct 2026 22:46:54 +0000
Message-ID: <571866.c6070569310@nixpkgs.nixlore.dev>
In-Reply-To: <571866@nixpkgs.nixlore.dev>
References: <571866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571866#issuecomment-6070569310
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571866`
Commit: `1c18abadea1a7d275e35a09495fd563c25b75753`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- codex-acp

  ✅ 2 packages built:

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
   Start at  22:19:37
   Duration  44.96s (tests 87%, import 11%, transform 1%)

    Isolate  76 workers spawned · ~64ms startup each (spawn + environment, per file)
             at least ~4.83s faster with isolate: false — reuses workers across files instead of one per file

</pre>
