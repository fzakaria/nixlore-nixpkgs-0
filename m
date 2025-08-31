From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.planetary-computer: 1.0.0.post0 -> 1.0.0
Date: Sun, 31 Aug 2025 04:37:55 +0000
Message-ID: <438794.c3239751194@nixpkgs.nixlore.dev>
In-Reply-To: <438794@nixpkgs.nixlore.dev>
References: <438794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438794#issuecomment-3239751194
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems a bit strange that nixpkgs-update seems to pick `1.0.0` to be higher than `1.0.0.post0`, as `1.0.0.post0` was actually released after `1.0.0` [c.f](https://github.com/microsoft/planetary-computer-sdk-for-python/releases), probably the release tag name wasn't correct.

However `1.0.0.post0` and `1.0.0` has only some minor changes done in github workflow [c.f](https://github.com/microsoft/planetary-computer-sdk-for-python/compare/v1.0.0...v1.0.0.post0), no changes in source code, so probably updating to `1.0.0` is better.
