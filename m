From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf: init at 1.0.0-beta.18
Date: Sun, 18 Oct 2026 22:44:37 +0000
Message-ID: <569193.c6256096426@nixpkgs.nixlore.dev>
In-Reply-To: <569193@nixpkgs.nixlore.dev>
References: <569193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569193#issuecomment-6256096426
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is it cloudflare-cf (it is almost the same as cloudflare-cloudflare) and not just cf? AFAIK, cf-cli is already taken, so it is not considered

I was concerned that a 2 letter package name might be too difficult to discover and saw several other cloudflare-related packages with a `cloudflare-` prefix, but I think you're probably right. There is plenty of precedent for 2 letter names, and also `cf` is the official upstream name (and by a large organization), so it's probably reasonable enough.
