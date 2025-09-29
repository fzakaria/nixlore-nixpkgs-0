From: "edejong" <edejong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcec: enable build on darwin platform
Date: Mon, 29 Sep 2025 16:42:35 +0000
Message-ID: <445550.c3348008242@nixpkgs.nixlore.dev>
In-Reply-To: <445550@nixpkgs.nixlore.dev>
References: <445550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445550#issuecomment-3348008242
X-GitHub-Login: edejong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse, thanks and ping :)

Just curious, maybe you could point me in the right direction: I currently only have a MacBook Pro M1 and tried to go through the verification steps from the PR template, but I hit roadblock after roadblock.

For example: `nixpkgs-review` would just error on some unrelated package. When rebasing onto a newer commit from nixpkgs/master it would error on a different package.

- Are the verification steps and tests supposed to work somehow using an aarch64-darwin system?
- Should I have based my branch on a different (eg more stable) nixpkgs branch to prevent spurious failures or are these failures something I should report/fix?
- How much of these steps are also verified by CI on GitHub?
- Should it be possible to cross-compile and run tests for the other architectures?
- Is there some documentation somewhere that I missed on this?
- Would it be worthwhile to add a simple sanity check for the cecclient binary, to see if running it outputs the expected version number without crashing for example?

I'd love to contribute more as there's frequently stuff excluded from darwin even though it should work, so if there's some way to check off more of the tests (including other architectures) on my M1 I'd love to know, especially if testing cross compiled packages is supposed to be feasible :)
