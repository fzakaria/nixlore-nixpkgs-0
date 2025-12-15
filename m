From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gpauth, gpclient: 2.4.6 -> 2.5.0; don't install .desktop on darwin; add booxter as maintainer
Date: Mon, 15 Dec 2025 01:20:34 +0000
Message-ID: <470816.c3652528791@nixpkgs.nixlore.dev>
In-Reply-To: <470816@nixpkgs.nixlore.dev>
References: <470816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470816#issuecomment-3652528791
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Binary-Eater Bumped it here.

I am not sure what you meant about `cargoHash` - it's inherited in `gpclient` (with `version`) and I don't think the bot PR failure is due to `cargoHash`. There were some other issues with the new version, related to file renames and included `openconnect` submodule, that needed to be fixed to make the package build.

---

I will keep this PR in draft for now since I need to test if it actually works (for now I only fixed the build). If someone can test it in addition to me, it would help too.
