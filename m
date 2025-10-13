From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: remove deprecated names
Date: Mon, 13 Oct 2025 16:36:26 +0000
Message-ID: <450404.r3332297295@nixpkgs.nixlore.dev>
In-Reply-To: <450404@nixpkgs.nixlore.dev>
References: <450404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450404#pullrequestreview-3332297295
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Personally, I am fine with not having throws for these in `lib`. It is far more obvious what the problem is than for random packages being removed (where we have the warn -> throw deprecation pattern).

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
