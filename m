From: "jaudiger" <jaudiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mistral-vibe: 2.23.3 -> 2.24.0
Date: Sat, 08 Aug 2026 06:55:19 +0000
Message-ID: <549949.c5225013980@nixpkgs.nixlore.dev>
In-Reply-To: <549949@nixpkgs.nixlore.dev>
References: <549949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549949#issuecomment-5225013980
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549949`
Commit: `69ef1978dfa4ef665793f2951c3ee7d224b7c039`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 6 packages built:

- mistral-vibe
- python313Packages.agent-client-protocol
- python313Packages.mistralai
- python313Packages.outlines
- python314Packages.agent-client-protocol
- python314Packages.mistralai

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels/nixpkgs&quot;]</pre>
