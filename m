From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] home-assistant: 2026.1.2 -> 2026.1.3
Date: Sat, 24 Jan 2026 01:54:11 +0000
Message-ID: <483194.c3793393218@nixpkgs.nixlore.dev>
In-Reply-To: <483194@nixpkgs.nixlore.dev>
References: <483194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483194#issuecomment-3793393218
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I make home-assistant exempt from the mass-rebuild check (as long as it's under, like, 1500 rebuilds)? I see these have been merged to master recently, and the rebuilds being >1000 isn't new.

I think that would be a good idea. Are you talking about excluding the wip-home-assistant branch or excluding the home-assistant-components-tests packages from the count?
