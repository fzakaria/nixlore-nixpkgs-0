From: "Knuspii" <Knuspii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctx7: init at 0.3.9
Date: Mon, 23 Mar 2026 13:32:44 +0000
Message-ID: <501343.r3991756680@nixpkgs.nixlore.dev>
In-Reply-To: <501343@nixpkgs.nixlore.dev>
References: <501343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501343#pullrequestreview-3991756680
X-GitHub-Login: Knuspii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've tested this using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
- [x] **Builds successfully** on `x86_64-linux`.
- [X] **Basic checks**:
  - `ctx7 -V` outputs `0.3.6`.
  - `ctx7 -h` and `ctx7` also works.

Use `platforms = lib.platforms.unix;` instead of `platforms = with lib.platforms; linux ++ darwin;`, as unix is the idiomatic alias for both in nixpkgs.

But looks good to me. 👍
