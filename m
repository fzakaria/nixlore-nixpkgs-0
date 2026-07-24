From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.30.0 -> 4.31.0
Date: Fri, 24 Jul 2026 18:20:44 +0000
Message-ID: <539263.c5073099148@nixpkgs.nixlore.dev>
In-Reply-To: <539263@nixpkgs.nixlore.dev>
References: <539263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539263#issuecomment-5073099148
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage thanks for your contribution.  However, this particular update required some refactoring: instead of relying on a patch, @nadja-y made an upstream change (https://github.com/leanprover/lean4/pull/13196) to simplify packaging of Lean4.  This is reflected in @xhalo32's PR #538035.  That PR hasn't been merged in time, and a new version of Lean4 has been released, so that PR has been subsumed by #545312, which also includes some OpenSSL stuff.

Anyways, all this to say that I'll close this PR, but the effort is very much appreciated nonetheless.
