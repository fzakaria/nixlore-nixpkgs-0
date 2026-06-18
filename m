From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s6: s6-log: fatal: unable to iopause: Invalid argument (macOS)
Date: Thu, 18 Jun 2026 14:34:54 +0000
Message-ID: <529958.c4743029960@nixpkgs.nixlore.dev>
In-Reply-To: <529958@nixpkgs.nixlore.dev>
References: <529958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529958#issuecomment-4743029960
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I mean check which s6 commit, of the ones in between those two versions, introduces the regression when built with Nix.  Again, you can do this by overriding the s6 package to point its src to a git checkout.
