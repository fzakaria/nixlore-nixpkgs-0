From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 8.2.2 -> 7.2.11
Date: Sat, 11 Oct 2025 18:49:36 +0000
Message-ID: <450811.c3393585230@nixpkgs.nixlore.dev>
In-Reply-To: <450811@nixpkgs.nixlore.dev>
References: <450811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450811#issuecomment-3393585230
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fixes a security update issue rated 10.0:

https://redis.io/blog/security-advisory-cve-2025-49844/

No need to backport as 7.2.11 is in 25.05.
