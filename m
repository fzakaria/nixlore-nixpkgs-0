From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-settings-daemon, cosmic-applets: deduplicate internal dependencies
Date: Mon, 23 Mar 2026 20:02:14 +0000
Message-ID: <502494.c4113349620@nixpkgs.nixlore.dev>
In-Reply-To: <502494@nixpkgs.nixlore.dev>
References: <502494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502494#issuecomment-4113349620
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the package is broken right now and this fixes it in the most minimal way possible, I'm inclined to just merge it now. I'm a bit surprised the breakage ever got past review in the first place; I'd have thought that `nixpkgs-review` would have caught it. I'm also surprised *upstream*'s checks didn't catch it either.

@NixOS/nixpkgs-merge-bot merge
