From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gnome2: drop package set
Date: Wed, 05 Aug 2026 12:50:06 +0000
Message-ID: <544888.c5191932956@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888#issuecomment-5191932956
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, for `factor-lang`, are we looking at a hard upgrade to the upcoming 0.102 release (which brings GTK3 support) simultaneously dropping older Factor versions?

That will likely have to be the case, though it won't happen in this PR. Unless we can keep around the older versions without GTK 2 (maybe they degrade gracefully? we'll have to see)
