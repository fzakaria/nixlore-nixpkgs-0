From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_audiolib: fix missing ogg input, cmake deprecation warning
Date: Tue, 14 Oct 2025 15:03:04 +0000
Message-ID: <451749.r3336139199@nixpkgs.nixlore.dev>
In-Reply-To: <451749@nixpkgs.nixlore.dev>
References: <451749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451749#pullrequestreview-3336139199
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`devilutionx` seems to be well maintained upstream and is broken due to `stormlib` dependency failing. I'm in favor of dropping this package as soon as they get rid of it and leave it limping along until then.

~Could you add `badPlatforms = lib.platforms.darwin;` to `meta`?~ Fixed on `master`.
