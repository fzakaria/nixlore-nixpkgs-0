From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Sat, 18 Jul 2026 22:37:21 +0000
Message-ID: <509697.c5013194717@nixpkgs.nixlore.dev>
In-Reply-To: <509697@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#issuecomment-5013194717
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth So, I think @emilazy suggested we just do away with nix print-dev-env entirely. It's pretty cumbersome to support and may not even make sense for certain languages. What do you think?

This will bitrot without support, and I'd like to try to get progress made on this, so I'm converting it from a draft to ready for review, I don't want to have to keep fixing nasty conflicts every time someone decides to refactor stdenv. Would be nice to discuss during one of this week's nix team meetings.

I'd like to at least get this wrapped up before I start trying to push on CLI and flake stabilization.
