From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 03 Jul 2026 16:27:51 +0000
Message-ID: <537261.c4878021278@nixpkgs.nixlore.dev>
In-Reply-To: <537261@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#issuecomment-4878021278
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I do understand where the idea is coming from, but isn't this a bit too implicit?

Like, I feel we're already having slightly different ways of secret handling everywhere (and I don't think we can fully avoid this since some applications have... creative ways of handling these). And this seems like yet another thing to keep in mind.

The benefit of the current patch is that it's at least relatively clear what's happening under the hood.
