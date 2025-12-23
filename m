From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar-bookshelf1: move to live src on sourceforge
Date: Tue, 23 Dec 2025 02:30:48 +0000
Message-ID: <473054.c3684826559@nixpkgs.nixlore.dev>
In-Reply-To: <473054@nixpkgs.nixlore.dev>
References: <473054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473054#issuecomment-3684826559
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've written some automation to force a rebuild of the src attribute and the derivation itself to ensure on my end that the build does in fact pass. Note that most of the time this is orthogonal to nixpkgs-review, since in the case that the src hasn't. changed, I think nixpkgs-review pulls the derivation from the cache? I think nixpkgs-review will also pull the src from the cache.

I have run it through all my open PRs. And, I ran it through all of my closed PRs to make sure none of them have glaring mistakes like this. There was one mismatched hash that did not get fixed (pyml), and few packages where I mispelled the package name in the commit message.
 
 > I have to checkout each of your PRs, invalidate its hash and recalculate it to prove that your changes are correct
 
I am hoping that this prevents you from needing to do this
