From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sat, 15 Aug 2026 17:55:58 +0000
Message-ID: <490985.c5303504377@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-5303504377
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TBH i'm pretty done guys. This PR is very large, and I'm tired of pulling and pulling to get this over the finish line.

I'm sorry for the part I played in this. I've just been very busy, though I'm afraid that's about the most I can say - I'd prefer to keep the details private.

> I am vehemently opposed to LLM usage in any way shape or form. I made this clear above. Seeing walls of LLM text as a response to me saying 'dont use LLM in my fork', motivated me to drop all commits that were not my own or @SigmaSquadron's.

To each their own; I can respect that. Thanks for clarifying.

> @TheRealGramdalf, I asked you to move your new commits to a separate PR because this one is huge, not because I want to kick you out and claim credit for your part of the work.

Thank you for making that clear, and sorry if what I said came across the wrong way. I didn't intend to be accusatory, rereading it now I can see my frustration getting the better of me. Apologies for the kerfuffle.

---

Going forward, here's what I propose:

- I'll split the module and test refactor into a separate PR
- The addition of plugins/the fetcher can be left to @jackrosenberg which can happen in a separate PR
- I'll do my best to fix the documentation, but I won't let that drag my PR on forever. I'll prioritize getting the actual module changes merged, and docs improvements can happen later if needed
- I'll try to get things merged ASAP

Does that sound reasonable?
