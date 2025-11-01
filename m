From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314: build with JIT support
Date: Sat, 01 Nov 2025 14:11:02 +0000
Message-ID: <446749.c3476405596@nixpkgs.nixlore.dev>
In-Reply-To: <446749@nixpkgs.nixlore.dev>
References: <446749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446749#issuecomment-3476405596
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicates https://github.com/NixOS/nixpkgs/pull/348786 somewhat. The issue is that we will not be able to enable this on the default python due to infinite recursion with llvm, ninja, etc.

I also don't think this has a high priortity with the the performance impact JIT  currently has.
