From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyopensprinkler: 0.7.19 -> 0.7.21
Date: Mon, 17 Aug 2026 08:15:47 +0000
Message-ID: <553561.c5313535145@nixpkgs.nixlore.dev>
In-Reply-To: <553561@nixpkgs.nixlore.dev>
References: <553561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553561#issuecomment-5313535145
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 1 package failed to build:
> home-assistant-custom-components.opensprinkler

This package (`python3Packages.pyopensprinkler`) often must be updated in lock step with `home-assistant-custom-components.opensprinkler`. In https://github.com/vinteo/hass-opensprinkler/commit/3eb4627333b9263d4fb2a15bf42dbad87dfa5924, `home-assistant-custom-components.opensprinkler` started expecting `pyopensprinkler==0.7.20`, which was released in v2.0.0.

I don't have time to fix this right now. The last time I tried to, it got addressed by a [big batch of home-assistant updates](https://github.com/NixOS/nixpkgs/pull/549606).

I'm pretty busy right now, so not going to fix this right now.
