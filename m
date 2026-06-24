From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: remove broken perf patch from curl
Date: Wed, 24 Jun 2026 12:27:19 +0000
Message-ID: <534757.c4789273325@nixpkgs.nixlore.dev>
In-Reply-To: <534757@nixpkgs.nixlore.dev>
References: <534757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534757#issuecomment-4789273325
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a good point but, currently, this breaks the Lix build entirely which I consider quite critical. Given that we've had more than enough time without the patch as the status quo apparently without such bug reports surfacing, I don't see that as an argument against reverting to the status quo.

The patch intends to fix a performance issue. Hitting the performance issue is strictly preferable to Lix not working at all – regardless of whether you'd even hit it.
