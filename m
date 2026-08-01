From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyopensprinkler: 0.7.17 -> 0.7.18
Date: Sat, 01 Aug 2026 22:48:40 +0000
Message-ID: <547402.c5153823339@nixpkgs.nixlore.dev>
In-Reply-To: <547402@nixpkgs.nixlore.dev>
References: <547402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547402#issuecomment-5153823339
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 1 package failed to build:
> home-assistant-custom-components.opensprinkler

We need a version of `home-assistant-custom-components.opensprinkler` with <https://github.com/vinteo/hass-opensprinkler/commit/c63fcf690453b00da1cd6afd6520e09378a478fe>.

I don't have time to do this myself right now. I wonder if there's a better way to keep these two in sync?
