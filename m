From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: Use `finalAttrs` pattern, fix `meta.changelog`
Date: Sun, 27 Sep 2026 23:36:07 +0000
Message-ID: <510073.c5860874628@nixpkgs.nixlore.dev>
In-Reply-To: <510073@nixpkgs.nixlore.dev>
References: <510073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510073#issuecomment-5860874628
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened #567698 as a complementary way to run `buildstream-plugins`' test suite: as a NixOS VM test (`nixosTests.buildstream-plugins`) with real `/dev/fuse` access, instead of the sandboxed `nativeCheckInputs`-based derivation check. It's rebased on top of this PR's `finalAttrs` branch, so it depends on this one merging first.
