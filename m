From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbvalidate: set pname and version
Date: Sun, 01 Feb 2026 02:12:51 +0000
Message-ID: <485770.r3734499364@nixpkgs.nixlore.dev>
In-Reply-To: <485770@nixpkgs.nixlore.dev>
References: <485770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485770#pullrequestreview-3734499364
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IMHO it doesn't make sense to set a version here because the package is part of nixpkgs itself. Every time you want to change `xkbvalidate.c` you also need to make sure that you don't forget to bump the version. If the linked issue is the only reason for doing so, I'd even more strongly oppose this because the package should not be part of Repology *at all* since it has no use outside of nixpkgs.
