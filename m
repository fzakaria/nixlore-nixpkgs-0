From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: use brotli from nixpkgs instead of vendored copy
Date: Tue, 27 Oct 2026 12:05:39 +0000
Message-ID: <579247.c6441444175@nixpkgs.nixlore.dev>
In-Reply-To: <579247@nixpkgs.nixlore.dev>
References: <579247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247#issuecomment-6441444175
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might want to just get it over with and do 'all'.

Agree, done – fixed up into the first commit.

Makes you think, what would a large-scale "remove all bundled dependencies" operation look like in nixpkgs? Debian has [a good policy regarding this](https://www.debian.org/doc/debian-policy/ch-source.html#embedded-code-copies), so their eMudhra response was easy and fast.
