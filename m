From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: Reduce the amount of attrs inherited in derivation builders to improve file positioning
Date: Mon, 09 Feb 2026 17:40:29 +0000
Message-ID: <488794.c3873029375@nixpkgs.nixlore.dev>
In-Reply-To: <488794@nixpkgs.nixlore.dev>
References: <488794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488794#issuecomment-3873029375
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a deeper look at trivial-builders, some of this is salvageable because:

1. Rampant use of `inherit` which cannot be undone
2. Taking curried arguments rather than an attrset
