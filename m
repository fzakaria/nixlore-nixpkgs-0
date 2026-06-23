From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Tue, 23 Jun 2026 20:21:33 +0000
Message-ID: <533376.r4556498648@nixpkgs.nixlore.dev>
In-Reply-To: <533376@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#pullrequestreview-4556498648
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly concerned that the "test" CI [didn't run](https://github.com/NixOS/nixpkgs/actions/runs/28050423325?pr=533376), as there are definitely CI changes that need testing here. Have you tested the CI changes in a fork?

---

I stepped through the commit series and reviewed the diff. I didn't spot any issues, but I also won't pretend I've mentally evaluated every code path or integration point.

I did have a handful of questions and wording suggestions. I'm happy signing off once I've seen your thoughts on those.

After we've given others a chance to review, I'm comfortable merging and monitoring for any regressions, reverting if needed.
