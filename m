From: "xkeyC" <xkeyC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkProtonBinDerivation: re-apply wine.inf when the prefix version changes
Date: Fri, 13 Nov 2026 18:01:28 +0000
Message-ID: <581490.c6860876675@nixpkgs.nixlore.dev>
In-Reply-To: <581490@nixpkgs.nixlore.dev>
References: <581490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581490#issuecomment-6860876675
X-GitHub-Login: xkeyC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto `mkProtonBinDerivation` now that #580401 is merged. The fix is in the helper and only applies to releases that ship a `proton` script, so `luxtorpeda-bin` (#585753) is unaffected.
