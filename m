From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Thu, 25 Dec 2025 01:20:34 +0000
Message-ID: <472655.c3690688189@nixpkgs.nixlore.dev>
In-Reply-To: <472655@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#issuecomment-3690688189
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New problem: build of `qca` fails because `/nix/store/v6z6z60r94fmrg0gli90fc4frkgvg5p4-qtbase-5.15.18-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake` refers to `/nix/store/gilra199wlk01wlr09iss4mpcn63ra52-qtbase-5.15.18-bin/bin/qmake` but it should refer to the dev output instead: `/nix/store/v6z6z60r94fmrg0gli90fc4frkgvg5p4-qtbase-5.15.18-dev/bin/qmake` exists.
