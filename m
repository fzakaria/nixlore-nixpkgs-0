From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Fri, 08 Aug 2025 04:21:40 +0000
Message-ID: <428430.c3166522071@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3166522071
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I hadn't looked that close. I guess there are multiple issues then, and once `compiler-rt-libc` works, `postgresql` would hit the same issue that `libpq` has now.

Actually the `compiler-rt-libc` stuff is a red herring since it doesn't create meaningful changes, and while there are in fact multiple issues they all boil down to things only working before because they were actually dynamically linked. See the comments I posted in https://github.com/NixOS/nixpkgs/issues/429535 (in fact I think this conversation should continue there).
