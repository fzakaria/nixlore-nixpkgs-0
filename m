From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Fri, 16 Oct 2026 11:44:36 +0000
Message-ID: <570550.c6214766355@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6214766355
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `tor-browser` does in fact vendor openssl (we have a binary package), but that looks fine, it is actually currently _newer_ than what we have in nixpkgs.

(im one of our tor-browser maintainers.) indeed it does. i don't mind pulling in our openssl instead; it's just used for the `tor` binary within tor browser. i haven't felt too pressed about getting to it since tor-browser updates at least every two weeks, and they pull the latest openssl at time of update at that point, so they're rarely far behind. but we probably should pull in our own openssl, or even our `tor` (since that updates faster, and ive talked to the tor browser team and confirmed it poses no privacy risk) to fix this soon.
