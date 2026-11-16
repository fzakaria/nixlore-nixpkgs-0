From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: mention `allowUnfreePackages` in help text
Date: Mon, 16 Nov 2026 18:44:13 +0000
Message-ID: <547375.c6925689146@nixpkgs.nixlore.dev>
In-Reply-To: <547375@nixpkgs.nixlore.dev>
References: <547375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547375#issuecomment-6925689146
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dwt Since this error message has a lot less real estate than the documentation, I'm not sure how much I could really rewrite here (note that this PR is solely to add `allowUnfreePackages`, not to rewrite remediations in general), esp. since the philosophy of these remediations seems to be more about giving a quick and specific way to fix the error the user has just encountered, instead of teaching the user all the various tricks and aspects of these options (which they can do by searching for the option names in a search engine or in the manual). I could certainly add a reference/link to the manual (though it's impossible to have permalinks to the manual, but that should not be a big problem).
