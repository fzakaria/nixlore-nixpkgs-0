From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs: improve withPackages test
Date: Wed, 02 Sep 2026 05:42:02 +0000
Message-ID: <558880.r5086006864@nixpkgs.nixlore.dev>
In-Reply-To: <558880@nixpkgs.nixlore.dev>
References: <558880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558880#pullrequestreview-5086006864
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Haven’t tested it, though.

As a suggestion, I’d add a comment around the `(sleep-for 2.5)`, acknowledging its fragile nature, and maybe prompting future us to look for an alternative approach.

Reviewed-by: panchoh <panchoh@users.noreply.github.com>
