From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rustc-wrapper: use explicit substitution instead of substituteAll
Date: Fri, 13 Mar 2026 13:08:31 +0000
Message-ID: <485294.c4054957311@nixpkgs.nixlore.dev>
In-Reply-To: <485294@nixpkgs.nixlore.dev>
References: <485294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485294#issuecomment-4054957311
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I add `lib.escapeShellArg` to the whole of `sysrootFlag` instead of `sysroot` the build breaks - I assume because of the space. I would expect a similar problem to occur if `defaultArgs` is escaped in this way. Using the originally proposed `replaceVars` would avoid all those pitfalls, no?
