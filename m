From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Thu, 15 Oct 2026 10:00:28 +0000
Message-ID: <573155.c6189460561@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-6189460561
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found one more shortcoming with it, though (apart from the double build): When a user applies additional overrides (via overrideAttrs) to the main derivation, those don't carry over to the internal unchecked derivation.

Ah yes, that is an important thing to fix as well.

> I'll include your commit as-is for proper attribution.

I dont care about that. Lets just make the commit history readable and understandable as you see fit.
