From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgx: enable strictDeps, enable structuredAttrs
Date: Sun, 06 Sep 2026 17:17:56 +0000
Message-ID: <552762.c5560858208@nixpkgs.nixlore.dev>
In-Reply-To: <552762@nixpkgs.nixlore.dev>
References: <552762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552762#issuecomment-5560858208
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it looks like `gx` relies on a deprecated IPFS endpoint which doesn't even work anymore. We can't reasonably make it work unless we patch gx. It seems unlikely there are any consumers. I'm in favor of just dropping.
