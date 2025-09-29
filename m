From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: 2.255 -> 3.0.1
Date: Mon, 29 Sep 2025 19:16:42 +0000
Message-ID: <447109.c3348683466@nixpkgs.nixlore.dev>
In-Reply-To: <447109@nixpkgs.nixlore.dev>
References: <447109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447109#issuecomment-3348683466
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jixxed/ed-odyssey-materials-helper/compare/2.255...3.0.1

Seems like the new icon is in fact the reason for the new major version, possibly the move to a 3 number version too.

I've noticed that a few features (CAPI login, colonisation market search) are broken (not because of this update, they were already broken), due to the related IDs and API hostnames being moved to build secrets. I've investigated extracting them from the official builds, which is technically possible, but a bit cursed. Why are things that need to end up in the binary "secrets" in the first place. I'm not sure what I'm going to do with those.

But this PR LGTM.
