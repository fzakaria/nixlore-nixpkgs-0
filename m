From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 16:48:09 +0000
Message-ID: <442035.c3281831968@nixpkgs.nixlore.dev>
In-Reply-To: <442035@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#issuecomment-3281831968
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have never had good experiences with `lib.toDerivation`, which reliably fails for me with `error: expression did not evaluate to a valid derivation (no 'drvPath' attribute)`.

Yes, that would probably happen when trying to instantiate (?) that thing, I guess. It's just a dummy derivation that this function creates, not a "real" one.
