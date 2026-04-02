From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libldac-dec: fix decoder initialization failure
Date: Thu, 02 Apr 2026 22:51:52 +0000
Message-ID: <502690.c4180889638@nixpkgs.nixlore.dev>
In-Reply-To: <502690@nixpkgs.nixlore.dev>
References: <502690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502690#issuecomment-4180889638
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/O2C14/libldac-dec/issues/3 we were actually using some ghidra decompiled version instead of the proper Sony one that also has seen some code fuzzing.
