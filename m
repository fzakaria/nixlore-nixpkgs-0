From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Mon, 25 Aug 2025 10:20:19 +0000
Message-ID: <427145.c3219679444@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3219679444
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The core problem is when master and staging have diverged in a way that we can’t have haskell-updates in a state which evals based on both?

That's one of the problems. Imho the bigger problem is that we can't make progress on required status checks or merge queues with this branch, because it regularly has merge conflicts that can only be solved when actually merging. Which is too late for the checks. And also this merge result will never be tested by CI before merging it into staging.
