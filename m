From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opensfm: odm-4-unstable-2026-07-01 -> 0.5.1-unstable-2026-07-13
Date: Tue, 14 Jul 2026 15:20:11 +0000
Message-ID: <436700.c4970866965@nixpkgs.nixlore.dev>
In-Reply-To: <436700@nixpkgs.nixlore.dev>
References: <436700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436700#issuecomment-4970866965
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced the problem with `nix-update -u` and found a fix.

> Let's merge after patching `version` and `map_modules` (I can do tomorrow)

I fixed the `version`, but what do you mean with `map_modules`?
