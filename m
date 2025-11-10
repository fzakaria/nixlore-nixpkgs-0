From: "aljazerzen" <aljazerzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zensical: init at 0.0.15
Date: Mon, 10 Nov 2025 19:49:48 +0000
Message-ID: <460052.c3513644922@nixpkgs.nixlore.dev>
In-Reply-To: <460052@nixpkgs.nixlore.dev>
References: <460052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460052#issuecomment-3513644922
X-GitHub-Login: aljazerzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want this merged yet, because:
- [x] [this PR](https://github.com/zensical/zensical/pull/38) fixes copying from readonly package install
- [x] [this PR](https://github.com/zensical/zensical/pull/45) fixes missing source files in pypi source distribution,
- [x] ~I'm getting `Error: Permission denied (os error 13)` from `zensical build`,~ fixed in [PR 72](https://github.com/zensical/zensical/pull/72),
- [x] a new release (0.0.x) with my PRs on PyPi is needed.

Until then, if anyone needs this, I have a fork of nixpkgs with [a working version here](https://github.com/aljazerzen/nixpkgs/tree/init-zensical-prerelease).
