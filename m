From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusty-diceware: 0.5.8 -> 0.5.10
Date: Mon, 25 May 2026 16:36:12 +0000
Message-ID: <522029.r4357885809@nixpkgs.nixlore.dev>
In-Reply-To: <522029@nixpkgs.nixlore.dev>
References: <522029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522029#pullrequestreview-4357885809
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff: https://codeberg.org/kakafarm/rusty-diceware/compare/diceware-v0.5.8...53975f17f5

Confirmed that with [`53975f17f5`](https://gitlab.com/yuvallanger/rusty-diceware/-/commit/53975f17f5f575720d724035bd715dd2dd75986d) codeberg is the new official repository. Package works (I would have been surprised if it didn't). LGTM.

I think it would also be fine calling the version just `0.5.10` as we are referencing the commit where the version in `Cargo.toml` was changed. The version is just not officially tagged.

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
