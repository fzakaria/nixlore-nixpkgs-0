From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iterm2: 3.6.6 -> 3.6.10
Date: Tue, 21 Apr 2026 18:51:59 +0000
Message-ID: <512113.c4291025344@nixpkgs.nixlore.dev>
In-Reply-To: <512113@nixpkgs.nixlore.dev>
References: <512113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512113#issuecomment-4291025344
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emaiax I asked in Matrix just now and someone responded with this link, indicating that the bot has indeed been trying to run the update script but it's been failing for some reason: https://nixpkgs-update-logs.nix-community.org/iterm2/

Unfortunately it looks like the error log is completely empty. I'm not sure what might be causing this, since it ran just fine on my MacBook earlier today. But the same person responded again saying this:

> though from what i can tell it also just doesn't end up creating prs for darwin-only packages since it hits unsupported platforms errors
