From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purefetch: init at 0.2.7
Date: Thu, 23 Jul 2026 22:54:08 +0000
Message-ID: <545037.r4768735782@nixpkgs.nixlore.dev>
In-Reply-To: <545037@nixpkgs.nixlore.dev>
References: <545037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545037#pullrequestreview-4768735782
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for making your first contribution!  The only thing I'm a little unsure about is:
>How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

from [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package).  There's also the question of whether you plan on continually maintaining the upstream repo.  That's not to say that you won't, but if you don't plan on it, it's probably not a good idea to add the package here.  I only say this because I see that the upstream repo is relatively new and I want to make sure that you intend to continue working on it in the future.

~~Seeing the disclosure on the upstream README, I should also ask if you used LLM-assistance to generate this code.  If so, this PR and the associated commits should follow the [Automation/AI Policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).~~

Edit: I just saw that your commits are tagged.
