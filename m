From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opensearch-py: disable failing async tests
Date: Fri, 29 Aug 2025 23:39:28 +0000
Message-ID: <438356.c3238716583@nixpkgs.nixlore.dev>
In-Reply-To: <438356@nixpkgs.nixlore.dev>
References: <438356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438356#issuecomment-3238716583
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is also addressed in #437778 by pinning pytest-asyncio. The latter seems cleaner to me; do you agree?

I'm fine with that. The big question is how many packages are downstream of `opensearch-py` -- pinning affects all the downstream packages.
