From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.cssselect
Date: Tue, 19 Aug 2025 12:37:43 +0000
Message-ID: <434974.c3200589037@nixpkgs.nixlore.dev>
In-Reply-To: <434974@nixpkgs.nixlore.dev>
References: <434974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434974#issuecomment-3200589037
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package defines this:

https://github.com/scrapy/cssselect/blob/948dd03083f536c49625d7fc4e43e69c72007794/pyproject.toml#L102-L103

Does that mean that for this package the default for pytest is not `.`, but rather `tests`? With #425191, it now tries to find tests from everywhere and that includes the `docs/` directory, which has a reference to `sybil`.
