From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: fix running with syntax-highlighting
Date: Tue, 06 Oct 2026 02:13:23 +0000
Message-ID: <569134.c6007934422@nixpkgs.nixlore.dev>
In-Reply-To: <569134@nixpkgs.nixlore.dev>
References: <569134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569134#issuecomment-6007934422
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a draft, CI hasn't requested a review from the maintainer; marking it ready would. On #557907 @SuperSandro2000 asked for the patch to apply unconditionally (`patches = [ ./pandoc-3.7.patch ];`) so it breaks once pandoc is bumped. That may be worth doing before review. cc @SuperSandro2000 @kashw2, who reviewed that attempt.
