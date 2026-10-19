From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] make lean4 the canonical lean
Date: Mon, 19 Oct 2026 13:17:04 +0000
Message-ID: <575317.c6268143951@nixpkgs.nixlore.dev>
In-Reply-To: <575317@nixpkgs.nixlore.dev>
References: <575317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575317#issuecomment-6268143951
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do agree that `lean` being an alias for `lean3` is a bad thing. However, changing it to point to lean4 is a breaking change. While I do think it's not that much of an issue, an other solution would be to deprecate `lean` to force people to swap for an explicit `lean3` or `lean4`, then remove `lean` for good, and then reintroduce it later on as a alias for `lean4`.

You are right in theory. But I doubt this change can actually break something since [the current version of lean3 on nixpkgs does not build](https://github.com/NixOS/nixpkgs/issues/574093) and lean3 is unmaintained for over 3 years already.

Also major version bumps are acceptable in merges into the master branch
