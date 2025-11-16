From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: 4.34 -> 4.38M3
Date: Sun, 16 Nov 2025 17:35:00 +0000
Message-ID: <462225.c3539010619@nixpkgs.nixlore.dev>
In-Reply-To: <462225@nixpkgs.nixlore.dev>
References: <462225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462225#issuecomment-3539010619
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar While I can appreciate your efforts to proactively suggest changes to avoid pushing work onto PR authors, I agree with @eclairevoyant that making an entirely separate PR is not great taste.

For the matter of `finalAttrs` and `rec`, I recommend putting more energy towards a policy for this, since we don't appear to have a clear recommendation. Indeed, I can't even find any documentation that suggests `finalAttrs` (or did I miss it?), even though a lot of reviewers have been pointing it out for a while now, and https://github.com/NixOS/nixpkgs/issues/310373 is still open too. The only thing I know of is a [recommendation against `rec` on nix.dev](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec), but that's not a Nixpkgs policy.
