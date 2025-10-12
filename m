From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraspberrypi: 0-unstable-2022-06-16 -> 0-unstable-2024-12-23
Date: Sun, 12 Oct 2025 11:28:49 +0000
Message-ID: <449772.c3394205258@nixpkgs.nixlore.dev>
In-Reply-To: <449772@nixpkgs.nixlore.dev>
References: <449772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449772#issuecomment-3394205258
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We prefer to use `patches` (or `substituteInPlace`) instead of cmake flags, for ease of futur debugging [#445447 (comment)](https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3379658679)

Thanks for that link. It explains the preference well and I had completely missed it.

Ofc, like you said, in this very specific case it *kinda* makes no difference.

I hope to deprecate `libraspberrypi` anyway #449925
I did just jump in at the deep end though, it's definitely beyond my usual work in nixpkgs

If anyone else can do some testing or help in other ways with #449925 it would be greatly appreciated!
