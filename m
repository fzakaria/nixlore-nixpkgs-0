From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: make mpv dependency optional
Date: Fri, 05 Jun 2026 12:06:11 +0000
Message-ID: <525593.c4631392252@nixpkgs.nixlore.dev>
In-Reply-To: <525593@nixpkgs.nixlore.dev>
References: <525593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525593#issuecomment-4631392252
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand. When doing the 0.21 update, mpv wasn't in the cache yet, and I noticed that it's pulling deno among other things, which is pretty heavy. Looking at [this](https://github.com/NixOS/nixpkgs/blob/5b05148328954d65995fcf531709c0f55689f514/pkgs/by-name/mp/mpv/package.nix#L37), maybe we can also override mpv by default to disable youtube support, which should significantly decrease the closure size.
