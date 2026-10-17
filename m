From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.dulwich if Git has `withBreakingChanges = true`
Date: Sat, 17 Oct 2026 19:35:26 +0000
Message-ID: <574788.c6239687858@nixpkgs.nixlore.dev>
In-Reply-To: <574788@nixpkgs.nixlore.dev>
References: <574788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574788#issuecomment-6239687858
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @me-and thank you. It's clearly an upstream issue. My inclination is to wait and see how upstream adapts to 3.0, but let me know if this is causing an immediate breakage so I can disable the failing tests.

No immediate breakage :) This blocks Nixpkgs moving to Git v3, but that's not expected until c. spring 2027.  I'm just raising this now so we have a clear idea of what work is remaining.
