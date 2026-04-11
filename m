From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [release-25.11] python3Packages.pymupdf: 1.26.7 -> 1.27.2
Date: Sat, 11 Apr 2026 20:07:58 +0000
Message-ID: <508692.c4230100915@nixpkgs.nixlore.dev>
In-Reply-To: <508692@nixpkgs.nixlore.dev>
References: <508692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508692#issuecomment-4230100915
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Uhm, doesn't 1.26.7 already have the fix? https://www.kb.cert.org/vuls/id/504749#solution~~

Oh, you're updating from 1.26.6, I see. Mind cherry-picking https://github.com/NixOS/nixpkgs/commit/c88c22e4c305821af1922f689998bf8d2f0d4d10 as well then? Then we'd have clean cherry-picks and correct commit messages.
