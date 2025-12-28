From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Sun, 28 Dec 2025 18:26:22 +0000
Message-ID: <473065.c3694941225@nixpkgs.nixlore.dev>
In-Reply-To: <473065@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#issuecomment-3694941225
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want the deprecation fix backported to 25.11 and ideally also to 25.05, however for those branches would be to redo the fixes from scratch instead of backporting, and especially to not fix any semantic errors in the derivations (i.e. only do a syntactic transformation) to guarantee there won't be any accidental regressions on stable. The respective maintainers may choose to backport the proper semantic fixes as appropriate, but that needs to be up to their judgement
