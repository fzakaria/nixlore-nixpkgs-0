From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 15 Sep 2025 15:36:16 +0000
Message-ID: <442652.c3292803059@nixpkgs.nixlore.dev>
In-Reply-To: <442652@nixpkgs.nixlore.dev>
References: <442652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442652#issuecomment-3292803059
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > same thing
> 
> Switching _off_ support for something shifts responsibility to users of the thing that was switched off. Switching _to_ something means that the maintainers of the package (such as me) have to take responsibility for it.

I explicitly said the intention would be switch from 3.11 to 3.12, not disable python 3.11 as you apparently interpreted 🤷 This sounds like a language barrier on your part, but there's nothing to debate on what I said.

I don't use ceph, I'm just reporting this on behalf of a few new users who are having trouble with `qemu_full` and I figured it would be the same amount of effort to report it myself vs. telling them how to report it and against which packages.



> Also note that [Python 3.11 is still supported upstream until October 2027](https://devguide.python.org/versions/).
> While the NixOS support timeline may vary, saying it "isn't realistically supported anyway" is a bit misleading especially given the glacial pace at which some software development happens.

That's lovely, but from prior discussions, the python maintainers in nixpkgs have explicitly mentioned they're only supporting 2 versions (current default + 1 prior), and so _nixpkgs_ is not really pouring development effort into python 3.11 packages. Obviously PRs to fix issues with 3.11 are not-unwelcome, but special-cased code is also an additional maintenance burden on an already overburdened, small team of python maintainers. Obviously they have the final say on whether they want to accept said burden.
