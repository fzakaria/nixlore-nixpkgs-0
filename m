From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gzip: inline handling of `$GZIP_NO_TIMESTAMPS`
Date: Mon, 31 Aug 2026 00:55:45 +0000
Message-ID: <550738.c5472393049@nixpkgs.nixlore.dev>
In-Reply-To: <550738@nixpkgs.nixlore.dev>
References: <550738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550738#issuecomment-5472393049
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made one small edit to the patch to fix a failing test (as GZIP_NO_TIMESTAMPS was set when the test was run). Just building, then we should be good to go.
