From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Sun, 07 Dec 2025 17:09:12 +0000
Message-ID: <437992.c3622562986@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3622562986
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upstream is [rewriting the application to use CEF again](https://github.com/Stremio/stremio-linux-shell/issues/19#issuecomment-3592995187), I gave packaging that a shot, based on @fxzzi's derivation: #468728. Got everything working so far, including all the hardware acceleration bits. I'll keep the PR a draft until upstream stabilizes and until we've decided how and when to move forward with the new Linux client.

(For some reason I didn't see the original CEF-based derivation that was posted here. It looks like the comment was deleted?)
