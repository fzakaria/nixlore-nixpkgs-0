From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: use system libgit2, sqlite, and zstd
Date: Sat, 07 Nov 2026 01:29:59 +0000
Message-ID: <584226.r5809202789@nixpkgs.nixlore.dev>
In-Reply-To: <584226@nixpkgs.nixlore.dev>
References: <584226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584226#pullrequestreview-5809202789
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds
- [x] runs post-build
- [x] ldd shows the new dependencies
- [ ] headless builds 

Wezterm builds and runs, `wezterm.headless` does not. Up to you if you want to fix it in this PR.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
