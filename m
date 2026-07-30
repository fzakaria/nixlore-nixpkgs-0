From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Thu, 30 Jul 2026 18:27:52 +0000
Message-ID: <491344.c5134745965@nixpkgs.nixlore.dev>
In-Reply-To: <491344@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#issuecomment-5134745965
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed up an autosquash-able commit that adds the update script I was discussing, which resolves some of my recent feedback.

If you're happy, please squash it with `git pull && git rebase -i --autosquash HEAD^^` and mark the relevant threads[^1] resolved.

[^1]: update script, DRY lock substitution, 7zip license, etc
