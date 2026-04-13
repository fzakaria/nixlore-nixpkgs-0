From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Single package fixpoint step 2: add `mkPackage`
Date: Mon, 13 Apr 2026 08:12:32 +0000
Message-ID: <509008.r4097177024@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008#pullrequestreview-4097177024
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just first comments by reading through it once. I'll try to review more later.

`mkPackage` was simultaneously intended as a cleanup: simplifying the logic and exposing less internal stuff by default. I feel like some of that was lost.

We should aim to either
- only fix `mkDerivation` and keep everything as is (perhaps even allowing to opt out of the improved single fixpoint semantics)
- or provide a *clean* `mkPackage` alternative that's (at least in a way) simpler and more principled

So not something in-between those two.
