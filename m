From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shelter: init at 0-unstable-2026-06-05
Date: Fri, 03 Jul 2026 10:05:48 +0000
Message-ID: <490308.c4875076076@nixpkgs.nixlore.dev>
In-Reply-To: <490308@nixpkgs.nixlore.dev>
References: <490308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490308#issuecomment-4875076076
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rerunning nixpkgs-review before a merge would've revealed that this adds another insecure warning (due to `pnpm_9`, see https://github.com/NixOS/nixpkgs/issues/529285):

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490308`
Commit: `82c1517ecf9d2bbbf14a18b73e7cdc19ca0ba605`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- dorion
- shelter
