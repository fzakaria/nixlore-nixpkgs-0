From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: relies on executable names in driconf
Date: Sat, 03 Jan 2026 23:11:08 +0000
Message-ID: <476721.c3707434724@nixpkgs.nixlore.dev>
In-Reply-To: <476721@nixpkgs.nixlore.dev>
References: <476721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476721#issuecomment-3707434724
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that Firefox for me is consistently blocked for WSJ now (and my renderer string is "Mesa -- Apple M1 (G13G B1)"). The list created here does seem like this is the difference between using `makeBinaryWrapper` and `makeWrapper` but I haven't recompiled firefox with `makeBinaryWrapper` to test this out yet.
