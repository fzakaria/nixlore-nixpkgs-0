From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lean
Date: Wed, 14 Oct 2026 20:22:32 +0000
Message-ID: <574093.c6177607906@nixpkgs.nixlore.dev>
In-Reply-To: <574093@nixpkgs.nixlore.dev>
References: <574093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574093#issuecomment-6177607906
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's caused by a cmake update, the fix is probably https://github.com/leanprover/lean4/commit/db265dad9f7844c564da7030e64df29d423f505d. Just applying that commit as a patch didn't work when I tried it, so it might be preferable to simply update the package, but I'll leave that decision to the maintainers.
