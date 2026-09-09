From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: fix fd leaks in the Wayland wl-clipboard backend
Date: Wed, 09 Sep 2026 22:16:23 +0000
Message-ID: <557418.c5609492715@nixpkgs.nixlore.dev>
In-Reply-To: <557418@nixpkgs.nixlore.dev>
References: <557418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557418#issuecomment-5609492715
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sithlord48 I think this PR shouldn't be merged, because not only does it revert behaviour Deskflow no longer supports, it inherently then becomes a support burden for the Deskflow team, which as it stands have limited capacity.

If there's demand for `wl-clipboard`, I would propose those who want it back vote on an issue in Deskflow's repo, but I don't see that demand in my limited exposure to Deskflow's community via IRC.

@flacks Do you agree we should close this?
