From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.afdko
Date: Sat, 27 Jun 2026 01:41:45 +0000
Message-ID: <535868.c4814602591@nixpkgs.nixlore.dev>
In-Reply-To: <535868@nixpkgs.nixlore.dev>
References: <535868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535868#issuecomment-4814602591
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the very least, an unconditional resize to `1` (in the edge case) is a change in behaviour for no reason, and there's no reason to introduce another intermediate variable either.
