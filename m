From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.looptime: disable failing time-based tests on darwin
Date: Mon, 23 Mar 2026 21:39:19 +0000
Message-ID: <502823.c4113861966@nixpkgs.nixlore.dev>
In-Reply-To: <502823@nixpkgs.nixlore.dev>
References: <502823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502823#issuecomment-4113861966
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the failures were already there before ?

Both on `master` and on this PR, I'm seeing:

- `tests.home-assistant-component-tests.otbr` failing (same errors as above)
- `tests.home-assistant-component-tests.homeassistant_sky_connect` succeeding
- `tests.home-assistant-component-tests.homeassistant_connect_zbt2` succeeding

(all tested on `x86_64-linux`)
