From: "nathanscully" <nathanscully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nail-parquet: 1.6.5 -> 1.9.0
Date: Thu, 02 Jul 2026 06:41:42 +0000
Message-ID: <512397.c4862909278@nixpkgs.nixlore.dev>
In-Reply-To: <512397@nixpkgs.nixlore.dev>
References: <512397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512397#issuecomment-4862909278
X-GitHub-Login: nathanscully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally on \`aarch64-apple-darwin\` (macOS): builds from source cleanly, \`nail --version\` reports \`1.9.0\`, and basic functionality works (CSV→Parquet convert, \`head\`, and \`count\` all behave correctly). LGTM.

@NixOS/nixpkgs-merge-bot merge
