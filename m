From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rssguard: 4.8.6 -> 5.2.5, modernize, add Darwin support
Date: Mon, 19 Oct 2026 19:31:44 +0000
Message-ID: <574680.c6275551754@nixpkgs.nixlore.dev>
In-Reply-To: <574680@nixpkgs.nixlore.dev>
References: <574680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574680#issuecomment-6275551754
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver looks good on darwin, last thing is the switch to 5.x appears to be somewhat of a breaking change per the [5.0.0 tag notes](https://github.com/martinrotter/rssguard/releases/tag/5.0.0).

> This is the first release of the brand-new 5.x RSS Guard line. Database files from the RSS Guard 4.x line are NOT compatible with this release because a massive overhaul of the database layer was performed. The database layer is now significantly more powerful, more maintainable, and in many cases, much faster.

Sounds like we need a breaking changes note in the 26.11 release log for the package.

--edit--

The stable docs have a page on migration: https://rssguard.readthedocs.io/en/stable/contrib/migrate.html
