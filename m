From: "backspace-phill" <backspace-phill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiiuse: move lib to lib output in darwin
Date: Sun, 10 May 2026 16:03:12 +0000
Message-ID: <518728.c4415721221@nixpkgs.nixlore.dev>
In-Reply-To: <518728@nixpkgs.nixlore.dev>
References: <518728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518728#issuecomment-4415721221
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518728`
Commit: `aed34419de4a09ac9628ae23e4a6fa4946a3d375`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 5 packages built:

- supertuxkart
- wiiuse
- wiiuse.dev
- wiiuse.doc
- wiiuse.lib

---

Error logs: `aarch64-darwin`

tests.config-nix-unit
<pre>warning: `--gc-roots-dir&#x27; not specified
error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels/nixpkgs&quot;]</pre>
