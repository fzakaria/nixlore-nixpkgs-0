From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haxl: work around broken Setup.hs
Date: Mon, 06 Oct 2025 15:48:56 +0000
Message-ID: <449093.r3305606580@nixpkgs.nixlore.dev>
In-Reply-To: <449093@nixpkgs.nixlore.dev>
References: <449093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449093#pullrequestreview-3305606580
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

yup this jank is required. i also have a working build up to glean at work but it's achieved via utter atrocities and i would love to slowly upstream doing it correctly at some point. an older version of my full horrible overlay is on the macOS support issue on glean. 

we've been having issues with libglog not shipping pkgconfig yet if we replace it with libfolly which contains the necessary cflags, cabal doesn't actually use them for some unknown reason. this is just an fyi for the process of getting glean working; can discuss further elsewhere.

Reviewed-by: lf- <lf-@users.noreply.github.com>
