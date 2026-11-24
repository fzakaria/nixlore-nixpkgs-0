From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: Enable simde when avaliable, simplify option handling
Date: Tue, 24 Nov 2026 23:18:16 +0000
Message-ID: <589746.c7147246341@nixpkgs.nixlore.dev>
In-Reply-To: <589746@nixpkgs.nixlore.dev>
References: <589746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589746#issuecomment-7147246341
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit concerned that we may not always get the SIMD backend(s) we want. And I would like to verify that using a debugger and/or disassembler, but I haven't found the time to do so yet.

Do you think it's okay to just merge it anyway?

I mean the worst case is probably slight-less-than-ideal performance... When I eventually do check and if I find something, I could still open a new PR then.

I'll approve, so you can merge (or not) as you see fit.
