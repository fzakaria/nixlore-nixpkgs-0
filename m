From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: fix building, update 4.6.0 -> 4.6.2
Date: Sat, 01 Nov 2025 14:35:25 +0000
Message-ID: <456881.c3476424635@nixpkgs.nixlore.dev>
In-Reply-To: <456881@nixpkgs.nixlore.dev>
References: <456881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456881#issuecomment-3476424635
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak If the vulnerable code is not actually used, can this be solved in the long run by factoring out the verify part of `python-ecdsa` to a new package and updating the affected plugins to use that safe package? Or is it easier just to switch the plugins to the Python package `cryptography` which Electrum itself uses?
