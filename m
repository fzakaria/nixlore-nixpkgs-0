From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/fix-maintainers.pl: replace perl script with python impl
Date: Wed, 28 Oct 2026 17:04:40 +0000
Message-ID: <579979.c6475436339@nixpkgs.nixlore.dev>
In-Reply-To: <579979@nixpkgs.nixlore.dev>
References: <579979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579979#issuecomment-6475436339
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to update the file where the maintainer changed their name, github handle, etc. These are all cases where that maintainer should file a PR.

I'd be more inclined to remove that script as obsolete. Alternately, build a new one to detect mismatches between our information and github's information; that should generate a report.
