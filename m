From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitMinimal when cross-compiling to targets that don't have working rust/cargo packages
Date: Thu, 15 Oct 2026 09:05:24 +0000
Message-ID: <574360.c6188494864@nixpkgs.nixlore.dev>
In-Reply-To: <574360@nixpkgs.nixlore.dev>
References: <574360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574360#issuecomment-6188494864
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should note: this is the first such failure I've spotted as part of the Git v3 preparation work tracked by #567918, but I expect there to be other similar failures. As such, any decisions here should either (a) set precedent for how we handle similar problems elsewhere with the Git v3 planning, or (b) justify why they're specific to `pkgsArocc` and shouldn't set a more general precedent.
