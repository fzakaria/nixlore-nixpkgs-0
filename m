From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] natscli: 0.2.2 -> 0.3.0
Date: Wed, 15 Oct 2025 14:01:09 +0000
Message-ID: <451787.c3406598425@nixpkgs.nixlore.dev>
In-Reply-To: <451787@nixpkgs.nixlore.dev>
References: <451787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451787#issuecomment-3406598425
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff it seems the bot isn't being triggered.
I doubt that it would be able to perform the backport anyway, due one of the commits needed being a piece of a treewide that was compressed into a singular commit.
Working around this singular commit (it was https://github.com/NixOS/nixpkgs/commit/e61bb30305eaa4ba193dbd09a6895c6a92958cd5) was the whole reason for the manual backport.

I'll update the message of the commit that I combined it into for this PR to include a reference to that commit.
