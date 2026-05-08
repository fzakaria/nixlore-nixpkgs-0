From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: appstream
Date: Fri, 08 May 2026 15:20:56 +0000
Message-ID: <514566.c4407577539@nixpkgs.nixlore.dev>
In-Reply-To: <514566@nixpkgs.nixlore.dev>
References: <514566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514566#issuecomment-4407577539
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/515614#issuecomment-4407431076: the fix did not work on my `aarch64-darwin` machine.

I also did a `git bisect` which showed that this build failure was introduced by #507470, in case that's helpful.
