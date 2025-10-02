From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: init strings.join
Date: Thu, 02 Oct 2025 15:31:50 +0000
Message-ID: <446278.c3361866245@nixpkgs.nixlore.dev>
In-Reply-To: <446278@nixpkgs.nixlore.dev>
References: <446278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446278#issuecomment-3361866245
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> raises the [Fairbairn threshold](https://wiki.haskell.org/Fairbairn_threshold)

Had to wrap my head around that. I normally think about individual functions _passing_ it or not.
What you're describing is setting a higher standard. That's great!

There's some subtlety to this, in the sense that this family of functions has a _system_ to its naming that can be understood and applied in a way that typical function families might not, but nonetheless, the principle applies.

So we should see this as a first step towards soft-deprecating the `concat*Strings*` family, and to recommend compositions with other functions instead.

This would be significantly more attractive with pipe-operators, which I support for this very reason and other instances of it (like combined list operations, etc (other than `concatMap` but let's not get into monads ;) ))
