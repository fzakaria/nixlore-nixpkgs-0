From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: build MinGW with the split GCC package set
Date: Wed, 14 Oct 2026 14:43:46 +0000
Message-ID: <573992.c6171028354@nixpkgs.nixlore.dev>
In-Reply-To: <573992@nixpkgs.nixlore.dev>
References: <573992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573992#issuecomment-6171028354
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pretty big change and it's not great to see it immediately be unable to even eval in CI. Several things to test pre-merge:

- [ ] https://github.com/ipetkov/crane
- [ ] WINE tests
- [ ] luajit
- [ ] glib
- [ ] openssl
- [ ] <Add your stuff here>

And I'll take a look with my workplace projects that use mingw.
