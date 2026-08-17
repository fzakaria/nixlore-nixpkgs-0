From: "alikhamze" <alikhamze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] picard: backport recent nix package updates
Date: Mon, 17 Aug 2026 04:22:32 +0000
Message-ID: <553517.c5311763109@nixpkgs.nixlore.dev>
In-Reply-To: <553517@nixpkgs.nixlore.dev>
References: <553517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553517#issuecomment-5311763109
X-GitHub-Login: alikhamze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two cherry-picks the bot is complaining about had to be done manually because the commits modified many files and doing cherry-picks as instructed in the backporting guidelines led to merge conflicts. I only pulled the changes from those commits to picard. Not sure if this is best practice for commits like this, but this seemed cleaner to me.
