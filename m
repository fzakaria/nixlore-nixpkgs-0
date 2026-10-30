From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio-server: 3.9.1 -> 3.11.0
Date: Fri, 30 Oct 2026 19:31:30 +0000
Message-ID: <581018.r5717705340@nixpkgs.nixlore.dev>
In-Reply-To: <581018@nixpkgs.nixlore.dev>
References: <581018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581018#pullrequestreview-5717705340
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Verified hashes match
- [x] Builds
- [x] Tests pass
- [x] Runs after build

> [!NOTE]
> After this staging cycle this package will likely fail to build as Rust packages will be forced to pull several native dependencies from Nixpkgs rather than their vendored sources. Eyeballing it, my guess is zstd, sqlite, and aws-lc will block the build, then there are others that we do not have infra for blocking yet but should be added if used: bzip2, libz, deflate, and liblzma. You can just add all to the buildInputs and then check with ldd after the fact to see what is needed (unless it statically links, which some do).

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
