From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: fix treefmt
Date: Mon, 20 Jul 2026 15:38:41 +0000
Message-ID: <543886.c5024108141@nixpkgs.nixlore.dev>
In-Reply-To: <543886@nixpkgs.nixlore.dev>
References: <543886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543886#issuecomment-5024108141
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah it's very ugly. tried splitting it with the `}` on a newline from the content and nixfmt didn't like that either. could've done `\` in bash to make the line less long but it didn't seem worth the rebuilds for such a trivial thing, even if just a few.
