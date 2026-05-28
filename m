From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: cleanups and minor version bumps
Date: Thu, 28 May 2026 13:59:13 +0000
Message-ID: <484741.c4564751676@nixpkgs.nixlore.dev>
In-Reply-To: <484741@nixpkgs.nixlore.dev>
References: <484741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484741#issuecomment-4564751676
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh, mostly, yes.  Except that PR didn't include the `__structureAttrs` and `strictDeps` changes, so now we're in for _another_ mass rebuild just to pick those up.  :(

I'll close this now and say more over in #506356.
