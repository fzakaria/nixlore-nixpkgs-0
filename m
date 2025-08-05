From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightning-utilities: 0.15.0 -> 0.15.1
Date: Tue, 05 Aug 2025 08:19:13 +0000
Message-ID: <431019.c3154059732@nixpkgs.nixlore.dev>
In-Reply-To: <431019@nixpkgs.nixlore.dev>
References: <431019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431019#issuecomment-3154059732
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `jsonargparse` is used in `src/lightning_utilities/cli/__main__.py`, maybe it's more than just a test dependency?

Good catch. It is listed as `Requires-Dist` in `METADATA`. I added it to `dependencies`.
