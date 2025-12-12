From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.3.5 -> 1.3.6
Date: Fri, 12 Dec 2025 03:32:12 +0000
Message-ID: <469975.r3570157371@nixpkgs.nixlore.dev>
In-Reply-To: <469975@nixpkgs.nixlore.dev>
References: <469975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469975#pullrequestreview-3570157371
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This change should do it (I hope). We could have disabled the whole test path, but what if other values of this test also fail? Those failures seem likely, so I made the decision to disable the whole test.
