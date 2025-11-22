From: "parisseb" <parisseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 11:13:01 +0000
Message-ID: <463804.c3566566734@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566566734
X-GitHub-Login: parisseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a check with valgrind on debian 11 x86_64 without memory error reported. chk_cas does not crash on debian arm64 in UTM on my Mac (make check works ok).
Is aarch64-darwin/clang equivalent to a native build on Mac OS? If so, I can check next week with my own builds of Giac/Xcas for Mac.
