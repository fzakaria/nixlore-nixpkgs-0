From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capstone_4, edb: fix build failure with cmake 4
Date: Sat, 18 Oct 2025 22:23:17 +0000
Message-ID: <452783.c3418881185@nixpkgs.nixlore.dev>
In-Reply-To: <452783@nixpkgs.nixlore.dev>
References: <452783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452783#issuecomment-3418881185
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, the first `nixpkgs-review` didn't show `edb` for some reason.

Yes, it was just failing because of cmake too ahah

It's why I repushed to add edb to the list fixed by this pr



> Although [eteran/edb-debugger#839](https://github.com/eteran/edb-debugger/issues/839) suggests that `edb` now works with capstone 5.

Just tested, and yeah mb for not seeing this. Although, I am not sure what would be the correct flow to update the capstone version used, as it does *not really* fit in the PR.

And either way, we still have `zepp-simulator` which seem to depend on it? (I don't have any way to test it tho, and it appears to be a whole lot of hack to make this package work, so...)
