From: "AWildLeon" <AWildLeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: 15.6.0 -> 15.6.2
Date: Sun, 18 Oct 2026 10:13:23 +0000
Message-ID: <575535.c6248630254@nixpkgs.nixlore.dev>
In-Reply-To: <575535@nixpkgs.nixlore.dev>
References: <575535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575535#issuecomment-6248630254
X-GitHub-Login: AWildLeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To answer your question: not quite. @r-ryantm tries to update most packages automatically, but it usually takes a few days after an upstream release, and it sometimes fails. So you’re absolutely welcome to contribute. Before you do, it’s worth searching the open PRs for the package name to avoid duplicates. If a bot PR already exists, testing it and leaving a review is a big help too.

My comment was really just a note from me as the maintainer of this package: I would have opened the PR myself by tomorrow evening at the latest. For Technitium specifically, a manual PR over the weekend can actually delay things, since it has to wait for someone with merge rights, and fewer people are around then. Timing matters even more for small packages like this one: bigger or more popular packages (e.g. glibc) tend to get reviewed quickly, while small ones can sit for a week or two. So where a maintainer is already on top of it, a manual PR isn’t necessary, but it’s never unwelcome. Thanks again for the contribution!
