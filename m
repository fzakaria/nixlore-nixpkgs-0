From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yadm: allow omitting some dependencies
Date: Sat, 09 May 2026 22:16:11 +0000
Message-ID: <516675.c4413831182@nixpkgs.nixlore.dev>
In-Reply-To: <516675@nixpkgs.nixlore.dev>
References: <516675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516675#issuecomment-4413831182
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll stop short of asking you to test/wait on this or pre-emptively adapt to it since I'm not sure how quickly it'll move, but I did open a PR addressing finalAttrs support:
- #518513

After thinking a little more I suspect it won't actually fix the `__structuredAttrs` and `strictDeps` complaints since I didn't update the final resholve drv to I include those in the PR. (Inclined to start with the smallest number of variables I can...).

If you're able to test before the PR moves and I'm not getting nit-picked a lot, we can probably fold it in; if not it's hopefully at least a shorter reach to address in a followup to both of these.
