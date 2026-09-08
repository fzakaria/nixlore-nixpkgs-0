From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirsearch: 0.4.3 -> 0.5.0, add top level alias (with toPythonApplication)
Date: Tue, 08 Sep 2026 03:02:35 +0000
Message-ID: <552696.r5136810720@nixpkgs.nixlore.dev>
In-Reply-To: <552696@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696#pullrequestreview-5136810720
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main issues still to address:
- `optional-dependencies` should be defined as attrset on the derivation, not `passthru` - and it should contain groups from upstream only.
- update script is necessary, otherwise automated version bumps of this package won't work.

The rest is not as material.
