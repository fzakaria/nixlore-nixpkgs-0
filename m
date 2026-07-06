From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_115: drop
Date: Mon, 06 Jul 2026 19:15:24 +0000
Message-ID: <536695.r4639014389@nixpkgs.nixlore.dev>
In-Reply-To: <536695@nixpkgs.nixlore.dev>
References: <536695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536695#pullrequestreview-4639014389
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`spidermonkey_115` should probably get a `throw` alias in `pkgs/top-level/aliases.nix`, like the one there is for `spidermonkey_91` right now. as per https://whattrainisitnow.com/release/?version=esr, i assume that'd go with the message that it's EOL from August 2026 (not that we've kept it up-to-date in Nixpkgs anyway). other than that, this looks good to me.
