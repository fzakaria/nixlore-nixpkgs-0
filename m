From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] GNOME updates 2026-02-14
Date: Mon, 16 Feb 2026 19:31:01 +0000
Message-ID: <490335.c3910230906@nixpkgs.nixlore.dev>
In-Reply-To: <490335@nixpkgs.nixlore.dev>
References: <490335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490335#issuecomment-3910230906
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490335-to-release-25.11 origin/release-25.11
cd .worktree/backport-490335-to-release-25.11
git switch --create backport-490335-to-release-25.11
git cherry-pick -x 3075e60eb42d2b9cab834ed5a946c3bdf28ae37f 4a2b8c43e9e8ebe9ad3d2305bf7f88c482ae26d5 a39e018e66640fca6fbd4e8205c424dd0702deab 1d0607fa71d9bd5b7b402f5e63e8a2c5da1e15fb 709508ca6e6581a3066fdbd6e0ca6e78fd686a5b a17fff3e1e54053e338846cf34c0d83026f82c51 d09e32a667368411148be94ac1a3ea76be46b2e1 1af54a32ada7b80f615ae6448f9afb04afcb5530
```
