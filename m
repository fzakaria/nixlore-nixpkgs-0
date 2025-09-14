From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc928Bindist: produce bindist for loongarch64-linux
Date: Sun, 14 Sep 2025 23:37:28 +0000
Message-ID: <429571.c3290037420@nixpkgs.nixlore.dev>
In-Reply-To: <429571@nixpkgs.nixlore.dev>
References: <429571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429571#issuecomment-3290037420
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started working on cross compiled bindists. Looks like producing these is not going to be a problem at all, so next is getting rid of references and wiring bootstrap up. Current plan is to try to statically link the bindists, so there will be no patchelfing required, but we can probably scrap that idea if there's any trouble.

I'll try to prove that it works for aarch64-linux (where it's kind of useless) for practical reasons (hardware access) and then try to revive armv7l bootstrap (since I do own (slow) hardware for that).
