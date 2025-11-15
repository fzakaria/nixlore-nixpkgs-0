From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-delete-all-messages: init at 0.0.2
Date: Sat, 15 Nov 2025 22:53:03 +0000
Message-ID: <459764.c3537025225@nixpkgs.nixlore.dev>
In-Reply-To: <459764@nixpkgs.nixlore.dev>
References: <459764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459764#issuecomment-3537025225
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yzhou216 is it necessary to change the versioning scheme? I hope the upstream repository maintainer will eventually return, and I would be happy to switch this package to the upstream repo. However, since that hasn't happened yet, I would prefer not to implement a specific versioning scheme at this time.

If you don't plan to maintain the fork in the long run, please open a PR with the upstream and use `fetchpatch` or `fetchpatch2` to apply the PR in the derivation.
