From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: prevent an empty path segment in PATH when `config.runtimeInputs` is empty
Date: Sun, 26 Jul 2026 17:07:45 +0000
Message-ID: <545570.c5084516426@nixpkgs.nixlore.dev>
In-Reply-To: <545570@nixpkgs.nixlore.dev>
References: <545570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545570#issuecomment-5084516426
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not very readable. Maybe rearrange things a bit?
> 
> Do you have a suggestion? The formatter does not really help to do something else.

Maybe move the expression from inside the `${}` into a separate variable?

But yeah, this is more of a stylistic nit and not a real blocker.

> > Also, did this cause any issues?
> 
> Yes and it's part of a more global set of changes.

Could you please link to an issue or maybe a comment outlining the problem that this PR is trying to solve? Thanks.
