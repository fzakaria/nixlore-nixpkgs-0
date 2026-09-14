From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add `packages` option
Date: Mon, 14 Sep 2026 15:06:45 +0000
Message-ID: <481862.r5199055933@nixpkgs.nixlore.dev>
In-Reply-To: <481862@nixpkgs.nixlore.dev>
References: <481862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481862#pullrequestreview-5199055933
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do wonder whether `symlinkJoin` is the most rubust solution, especially if we want to eventually deprecate the `/run/current-system/sw/share` approach. But i am looking forward to this, reading the polkit stuff this'll allow us to clean up a bunch of things.
