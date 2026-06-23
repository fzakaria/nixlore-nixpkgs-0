From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: run tests in debug profile
Date: Tue, 23 Jun 2026 10:58:00 +0000
Message-ID: <528878.c4778460616@nixpkgs.nixlore.dev>
In-Reply-To: <528878@nixpkgs.nixlore.dev>
References: <528878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528878#issuecomment-4778460616
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're now seeing timeouts on x86-64 too, so this PR should probably disable check phase on all platforms.

I've opened [an issue](https://github.com/matrix-construct/tuwunel/issues/491) with upstream to see if they have any ideas because thinking some more, 2h11m for a successful build on x86-64 does seem suspiciously long.
