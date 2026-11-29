From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ili2c: mark broken
Date: Sun, 29 Nov 2026 13:40:58 +0000
Message-ID: <594519.c7256722180@nixpkgs.nixlore.dev>
In-Reply-To: <594519@nixpkgs.nixlore.dev>
References: <594519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594519#issuecomment-7256722180
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@das-g it was a build failure (that's what I usually mean by "broken" without more info), but it got fixed : https://hydra.nixos.org/job/nixpkgs/unstable/ili2c.x86_64-linux/all 

My reasoning was that if the current build was failing, better update the package instead of fixing an old version. And then I've discovered that latest release can't work with nixpkgs currently (cf description), hence this. As it has been fixed in the meantime, this PR is not relevant any more, so I'm closing this.

That being said, keeping an old version of a project that cannot be updated in nixpkgs is debatable: if people wants to use it, they can still point to older nixpkgs, right? So I'll be in favor of removing it completely until it is fixed upstream. What do you think?
