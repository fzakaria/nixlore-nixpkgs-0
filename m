From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: mark packages broken
Date: Sat, 20 Sep 2025 09:32:21 +0000
Message-ID: <444422.c3314855731@nixpkgs.nixlore.dev>
In-Reply-To: <444422@nixpkgs.nixlore.dev>
References: <444422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444422#issuecomment-3314855731
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are a few that we fixed since the last hydra run, I think, so we might need to exclude some of these manually.

I ran unbreak.nu on the set of newly broken packages and removed those that actually build. All the latest fixes are now considered.

> I just made a hackage [revision](https://hackage.haskell.org/package/nvfetcher-0.7.0.0/revisions/) that fixes nvfetcher.

Since we probably won't bump hackage right now, I added a commit to jailbreak nvfetcher currently, we can then remove the jailbreak once we have the new revision.

---

From my perspective, this is ready to go.
