From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] bruno: 3.3.0 -> 4.0.0
Date: Tue, 08 Sep 2026 14:37:06 +0000
Message-ID: <560961.c5586863702@nixpkgs.nixlore.dev>
In-Reply-To: <560961@nixpkgs.nixlore.dev>
References: <560961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560961#issuecomment-5586863702
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might be missing something but it doesn't look like this addresses the CVE. I don't think there is a Bruno version out that does. Seems premature to backport v4.0.0 and close the security ticket if the security hole isn't patched until the next version to be released.

You're right, I'll remove the security tag. Even in version 4.1.0, the problem has not been fixed yet.
