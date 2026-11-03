From: "xkeyC" <xkeyC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkProtonBinDerivation: re-apply wine.inf when the prefix version changes
Date: Tue, 03 Nov 2026 03:21:18 +0000
Message-ID: <581490.c6594599665@nixpkgs.nixlore.dev>
In-Reply-To: <581490@nixpkgs.nixlore.dev>
References: <581490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581490#issuecomment-6594599665
X-GitHub-Login: xkeyC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am wondering how the other wine distributions in nixpkgs are handling that, as the issue does not sound very proton-ge specific to me.

Yes, as mentioned above, all forks of Proton-GE are affected by this issue. This PR will provide improvements for all Proton projects that use Proton-GE-based packaging.

However, this fix does not cover the Wine packaging (https://github.com/NixOS/nixpkgs/issues/321334), which is a separate issue (The root-cause fix for Wine would be to package it from source; I haven't do that.).
