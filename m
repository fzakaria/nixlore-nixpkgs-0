From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: Restore use of NixOS-provided exiftool
Date: Sun, 21 Jun 2026 22:55:49 +0000
Message-ID: <533313.c4763544493@nixpkgs.nixlore.dev>
In-Reply-To: <533313@nixpkgs.nixlore.dev>
References: <533313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533313#issuecomment-4763544493
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or at least the change in behavior?

I'm sorry unfortunately I can't. Too many components I've never worked with so far. At least I found that we need to hit this path: https://github.com/photostructure/exiftool-vendored.js/blob/6105e9fc975a0408e15f210640cecb657d4229d5/src/ExiftoolPath.ts#L94 But hey, a working solution not only a new issue.
