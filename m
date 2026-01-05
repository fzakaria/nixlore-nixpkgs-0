From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: relies on executable names in driconf
Date: Mon, 05 Jan 2026 15:05:26 +0000
Message-ID: <476721.c3710809822@nixpkgs.nixlore.dev>
In-Reply-To: <476721@nixpkgs.nixlore.dev>
References: <476721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476721#issuecomment-3710809822
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that Firefox for me is consistently blocked for WSJ now (and my renderer string is "Mesa -- Apple M1 (G13G B1)"). The list created here does seem like this is the difference between using `makeBinaryWrapper` and `makeWrapper` but I haven't recompiled firefox with `makeBinaryWrapper` to test this out yet.

`makeBinaryWrapper` vs `makeWrapper` makes no difference, but https://github.com/NixOS/nixpkgs/pull/476929 fixes it.

stable would also need a mesa 25.3 backport, in addition to that PR to be backported.
