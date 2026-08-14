From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Fri, 14 Aug 2026 22:48:26 +0000
Message-ID: <490985.c5298917366@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-5298917366
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've force pushed back to [51eed21](https://github.com/NixOS/nixpkgs/commit/51eed21443ff22a426aed5566a0e4bd01e46bb08). I truly don't mean to erase other's work, but will not have LLM assisted work in my PR. Feel free to open a separate PR based on this one. I will be fixing the conflicts in this and polishing this up in the next few days :). Hopefully we can finally get this rework merged, and open up some room for future work!

If you meant to drop my work as well, I'm quite frustrated by this. 

- I originally opened a PR with the vast majority of this refactor several years ago
- You found my PR and adopted it as part of another which introduced traefik plugins to nixpkgs/the module
- It was merged prematurely with changes that I missed during the review process that completely changed the approach to how things were done
- Those changes were reverted, and this PR was opened
- I did my best to stay up to date and help with this PR despite being very busy in my personal life
- I was given access to @jackrosenberg nixpkgs repository, and made many fixes
- I used AI *once*, following the proper guidelines outlined by nixpkgs, and in a very intentional way - specifically to substitute for my lack of capacity to overanalyze every portion of this very large PR. AI did not create **_any_** of the code that I pushed - that was all written by me, by hand. 
- I was asked to drop the commits I made, to move work to a separate PR. I did this (though I don't think I've published the branch to my fork of nixpkgs or opened a PR yet).
- I missed some of the more recent messages, my best guess as to why is that github doesn't deal with long discussions well.
- The PR has been reverted to a very broken state, discarding all of the work I have done since it was opened. 
- It wasn't made very clear to me why I should move my commits, and I assumed it was to split out the complexity of changing the module on top of introducing the plugins interface
- All of my work has been erased, though thankfully I have a copy of the bulk of the changes (the module and the tests) from my start at splitting things off
- The changes that still remain in this PR are almost all slight variations of my original code, changed in ways that I disagree with. 

If you don't want AI in "your" PR, I'm happy to take my code elsewhere. If that's the case, I'd ask that you remain consistent and drop the code that was based on my initial work as well. As I said on matrix, that means basically everything except for the plugins option and fetcher. 

I'm happy to collaborate if you're open to it, but I'm not okay with my work being essentially stolen and getting kicked out of my own project. If you want to include my work, then you need to include all of it. Even if it was mildly assisted by AI to move things along quicker as you so desperately seem to want.
