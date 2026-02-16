From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/man-db: add option to generate cache at runtime
Date: Mon, 16 Feb 2026 17:22:57 +0000
Message-ID: <488395.c3909678961@nixpkgs.nixlore.dev>
In-Reply-To: <488395@nixpkgs.nixlore.dev>
References: <488395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488395#issuecomment-3909678961
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work fine, I tested that:

- `man` completions in fish and `whatis` work
- the mandb is updated when a package is added/removed
- the `mandb.service` does not block the boot.

I wouldn't make the option mandb-specific, though. It should be on the same level as `generateCaches`, so the same thing can be implemented for mandoc as well, later.
