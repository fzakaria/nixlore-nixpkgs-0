From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: unpin 'pyhumps'
Date: Mon, 30 Mar 2026 11:02:25 +0000
Message-ID: <504959.c4154128725@nixpkgs.nixlore.dev>
In-Reply-To: <504959@nixpkgs.nixlore.dev>
References: <504959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504959#issuecomment-4154128725
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed the only reason `pyhumps` was pinned was because it was broken. However it was fixed around the same time...

I simplified the PR by unpinning `pyhumps`. I kept the switch to `python3` to make pinning dependencies (correctly) easier in the future.
