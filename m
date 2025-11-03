From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.25.1 -> 3.26.0
Date: Mon, 03 Nov 2025 17:08:54 +0000
Message-ID: <455460.c3481606356@nixpkgs.nixlore.dev>
In-Reply-To: <455460@nixpkgs.nixlore.dev>
References: <455460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455460#issuecomment-3481606356
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That said, i wouldn't expect literally every contributor to test musl routinely. I suspect it'll need bigger CI for that, along the lines of what @MatthewCroughan is doing in https://github.com/MatthewCroughan/nixos-musl and the associated CI. Until then, i suspect there'll always be musl regressions slipping through.
