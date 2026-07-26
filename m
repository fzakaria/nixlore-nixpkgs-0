From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] models-dev: sdk-v0.0.5-unstable-2026-07-17 -> sdk-v0.0.5-unstable-2026-07-26
Date: Sun, 26 Jul 2026 14:36:51 +0000
Message-ID: <545844.c5083933750@nixpkgs.nixlore.dev>
In-Reply-To: <545844@nixpkgs.nixlore.dev>
References: <545844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545844#issuecomment-5083933750
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545844`
Commit: `c5a3e112d6ae0be5f7b201c9c99a41cf0e76980a`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- cyberstrike

  :white_check_mark: 4 packages built:

- kilo
- models-dev
- opencode
- opencode-desktop

---

cyberstrike
<pre>    &quot;rekram1-node&quot;,
    &quot;thdxr&quot;,
    &quot;kommander&quot;,
    &quot;jayair&quot;,
    &quot;fwang&quot;,
    &quot;adamdotdevin&quot;,
    &quot;iamdavidhill&quot;,
    &quot;cyberstrike-agent[bot]&quot;,
    &quot;R44VC0RP&quot;
  ]
}
Generated models-snapshot.ts
Loaded 22 migrations
building cyberstrike-darwin-arm64
11227 | var module = await import(`@opentui/core-${process.platform}-${process.arch}/index.ts`);
                                  ^
error: Could not resolve: &quot;@opentui/core-darwin-arm64/index.ts&quot;. Maybe you need to &quot;bun install&quot;?
    at /nix/var/nix/b/0hf16hy77pra5vkvhin7pc4z2g/source/node_modules/.bun/@opentui+core@0.1.88+8e67d58793ed4a15/node_modules/@opentui/core/index-nkrr8a4c.js:11227:27

Bun v1.3.13 (macOS arm64)</pre>
