From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libevent: enable strictDeps, enable structuredAttrs, modernize
Date: Sat, 15 Aug 2026 02:28:00 +0000
Message-ID: <551849.r4942479753@nixpkgs.nixlore.dev>
In-Reply-To: <551849@nixpkgs.nixlore.dev>
References: <551849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551849#pullrequestreview-4942479753
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems reasonable enough to me. we don't know too much about libevent (we just made the most recent update) or structured attrs, but nothing in here seems like it'd be problematic with `strictDeps` or `__structuredAttrs` and diffoscoping builds reports no differences in outputs other than store paths to libevent itself.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
