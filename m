From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Wed, 01 Jul 2026 20:39:44 +0000
Message-ID: <537536.r4612726443@nixpkgs.nixlore.dev>
In-Reply-To: <537536@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#pullrequestreview-4612726443
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As  [I previously mentioned](https://github.com/NixOS/nixpkgs/issues/536990#issuecomment-4848183414), I'm slightly worried about the `mimalloc` & `cadical` going out of sync. Since this `updateScript` doesn't seem to bump those in any way, can we at least make sure that the build fails if those versions start lagging behind?

No too critical though, so, for anyone more familiar with the package, feel free to overturn my "request for changes".
