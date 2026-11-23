From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport staging-26.05] shadow: 4.19.4 -> 4.20.4, add tests, modernize
Date: Mon, 23 Nov 2026 22:20:58 +0000
Message-ID: <591949.c7115640805@nixpkgs.nixlore.dev>
In-Reply-To: <591949@nixpkgs.nixlore.dev>
References: <591949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591949#issuecomment-7115640805
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did have [some removals](https://github.com/shadow-maint/shadow/releases/tag/4.20.0), but balancing against the security issues that will be fixed by this PR (including a fix that _is_ one of the "breaking changes"), I think it's worth it. (And I favor backporting some changes that really don't break anything that people should have been using over applying patches to security-sensitive software; it's easy to apply patches in a way that doesn't fully fix the security issue, or to break something else.)
