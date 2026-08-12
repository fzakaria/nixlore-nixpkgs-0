From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.3.1 -> 3.4.7
Date: Wed, 12 Aug 2026 06:34:45 +0000
Message-ID: <550844.c5263213507@nixpkgs.nixlore.dev>
In-Reply-To: <550844@nixpkgs.nixlore.dev>
References: <550844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550844#issuecomment-5263213507
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we disable the timing sensitive `test_timeout` test?

I'll do that, and also replace the vendored patch with a `fetchpatch` now that https://github.com/PrefectHQ/fastmcp/pull/4796 is merged.
