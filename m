From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockatrice: 2026-02-22-Release-2.10.3 -> 2026-05-08-Release-3.0.0
Date: Mon, 08 Jun 2026 01:26:16 +0000
Message-ID: <518200.r4446180835@nixpkgs.nixlore.dev>
In-Reply-To: <518200@nixpkgs.nixlore.dev>
References: <518200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518200#pullrequestreview-4446180835
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Compiles and works fine for me.

The only issue I encountered is that it SEGFAULT when I click "show this user's games" (like https://github.com/Cockatrice/Cockatrice/issues/3979 but the stack trace is at `QObjectPrivate::connectImpl`). I don't think it's a packaging-related issue though.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518200`
Commit: `e773102824701c5c20eec329d3a060d82ebab0ef`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cockatrice

Reviewed-by: oxalica <oxalica@users.noreply.github.com>
