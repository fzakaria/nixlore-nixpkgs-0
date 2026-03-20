From: "Arun0A" <Arun0A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydal: 20260216.1 -> 20260313.1
Date: Fri, 20 Mar 2026 09:43:00 +0000
Message-ID: <501382.c4096879290@nixpkgs.nixlore.dev>
In-Reply-To: <501382@nixpkgs.nixlore.dev>
References: <501382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501382#issuecomment-4096879290
X-GitHub-Login: Arun0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the upstream diff, and I don’t see any new dependencies changes or build system modifications.

It is just a small runtime behavior adjustments (normalizing empty strings to None in some cases) which look safe overall.

So this update looks fine to me.
