From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: build with Bazel and install the sidecar binaries, 20261116.0 -> 20261130.0
Date: Wed, 09 Dec 2026 00:42:44 +0000
Message-ID: <597243.c7536166689@nixpkgs.nixlore.dev>
In-Reply-To: <597243@nixpkgs.nixlore.dev>
References: <597243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597243#issuecomment-7536166689
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's a lot simpler, for sure! 😅
> > My thought process was more "well, we may as well align with upstream fully".
> 
> Yeah, it's entirely understandable, our documentation do not recommend using Bazel in-tree because it can make maintenance longer term a bit harder, unless gVisor is unreasonable to package without Bazel, I'd delay that, IME. (as someone who is maintaining an out-of-tree advanced packaging of Gerrit using Bazel… !)
> 
> How do you want to proceed? I'm happy to leave your authorship and review your PR.

uh, I'd feel weird opening a PR that was entirely a mild adaptation of your work, and I think it's worth keeping this around potentially just in case the balance does shift, but I agree that switching over to Bazel is probably juice that isn't worth the squeeze here.
