From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-desktop: fix video playback
Date: Mon, 06 Jul 2026 17:03:48 +0000
Message-ID: <536760.c4895531020@nixpkgs.nixlore.dev>
In-Reply-To: <536760@nixpkgs.nixlore.dev>
References: <536760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536760#issuecomment-4895531020
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got confirmation [here](https://github.com/NixOS/nixpkgs/issues/519073#issuecomment-4895396806) that the user that experienced segfault _with_ QTWEBENGINE_FORCE_USE_GBM=0 has unusable visual glitches _without_ that variable. In other words, both situations makes the program unusable for them, but at least with this PR the program works for _some_ people. (And there's still the option to play around with the variable at runtime, since this PR uses --set-default, not --set).
