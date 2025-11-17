From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: 4.34 -> 4.38M3
Date: Mon, 17 Nov 2025 12:57:34 +0000
Message-ID: <462225.c3541708497@nixpkgs.nixlore.dev>
In-Reply-To: <462225@nixpkgs.nixlore.dev>
References: <462225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462225#issuecomment-3541708497
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the truth is, that while I tested whether `rec` is needed or not, I worked on a completely new branch and it was simply much easier to simply open a new PR, rather to explain how I think the commits should be separated etc.. I realized this is slightly offensive only after doing so :face_with_diagonal_mouth:. I must say however, that this is not the first time me and @eclairevoyant's have had negative interaction [[1][1], [2][2], [3][3]], and I think that has made me less hopeful in this thread. I'm sorry and I wish we could have restarted our relationship better.

[1]: https://github.com/NixOS/nixpkgs/pull/327517#issuecomment-2230105733
[2]: https://github.com/NixOS/nixpkgs/issues/404758#issuecomment-2888705761
[3]: https://github.com/NixOS/nixpkgs/issues/458078#issuecomment-3497204241

> Indeed, I can't even find any documentation that suggests `finalAttrs` (or did I miss it?), even though a lot of reviewers have been pointing it out for a while now, and #310373 is still open too.

We didn't discuss whether to use `finalAttrs` or not, but whether to use `rec` in addition to `finalAttrs`.

> The only thing I know of is a [recommendation against `rec` on nix.dev](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec), but that's not a Nixpkgs policy.

That's why using `rec` _along_ with `finalAttrs` is very rare in Nixpkgs (5 packages according to `git grep` and is simply not needed.

> [...] I recommend putting more energy towards a policy for this, since we don't appear to have a clear recommendation.

I agree :).
