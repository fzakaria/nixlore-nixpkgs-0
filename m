From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selfci: use system libgit2
Date: Mon, 09 Nov 2026 02:41:55 +0000
Message-ID: <585161.r5821090289@nixpkgs.nixlore.dev>
In-Reply-To: <585161@nixpkgs.nixlore.dev>
References: <585161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585161#pullrequestreview-5821090289
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds
- [ ] ldd shows libgit2
- [x] runs post-build

It seems to not actually link in libgit2, but the build fails without it. Maybe they just use a single function from the git2 crate of something that doesn't touch the actual library so the linker tosses it?

Thanks!

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
