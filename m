From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys-synlig: drop
Date: Wed, 24 Dec 2025 10:13:18 +0000
Message-ID: <473242.r3610555514@nixpkgs.nixlore.dev>
In-Reply-To: <473242@nixpkgs.nixlore.dev>
References: <473242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473242#pullrequestreview-3610555514
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Is this package actually broken or simply "unmaintained"?
If it still builds, marking is as `broken` is not the right action.

Also, is there an official statement from upstream stating that development has stopped? Or is your observation just based on the date of the latest commit?

If it is indeed "archived/unmaintained" AND if it does not make any sense to keep it around, then we should properly drop the package. This means removing the files and adding an entry in `pkgs/top-level/aliases.nix`.
