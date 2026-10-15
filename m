From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-bundle: 0.9.0 -> 0.12.0
Date: Thu, 15 Oct 2026 14:03:25 +0000
Message-ID: <567563.c6193961347@nixpkgs.nixlore.dev>
In-Reply-To: <567563@nixpkgs.nixlore.dev>
References: <567563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567563#issuecomment-6193961347
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is true, but it should be an update blocker for the future if every dependant is broken by the update. It's easy enough to fix, but just some coordination is required.

This isn't a leaf package, there is a manageable amount of dependants, and most of us dependant maintainers can quickly chime in when it happens.

FWIW, it can't be expected to look out for this if you aren't a Darwin user yourself. I'll consider adding myself as a maintainer too so we can catch such issues.
