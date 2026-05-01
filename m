From: "howtonotwin" <howtonotwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Fri, 01 May 2026 00:44:06 +0000
Message-ID: <514323.c4357136579@nixpkgs.nixlore.dev>
In-Reply-To: <514323@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#issuecomment-4357136579
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are `libc++.modules.json`, `std.cppm`, and friends even in the `lib` output of `libcxx`? Shouldn't they be moved to the `dev` output (and the `dev` output's `/lib` added to `-B`)?
