From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdelay: add build options, add mrtnvgr to maintainers
Date: Wed, 28 Jan 2026 14:17:57 +0000
Message-ID: <484721.r3716965678@nixpkgs.nixlore.dev>
In-Reply-To: <484721@nixpkgs.nixlore.dev>
References: <484721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484721#pullrequestreview-3716965678
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs, also the standalone now; thank you!

I did not test the build options, did you?
I'm not sure they work like this, since they output:
```
 -DBUILD_STANDALONE:BOOL=TRUE
 ```
 Whereas the original has ``ON`` and ``OFF``, instead.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484721`
Commit: `7d588f45b766caf0be0b45b8628310f892554fe6`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qdelay
