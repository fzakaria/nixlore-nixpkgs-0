From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Wed, 18 Nov 2026 07:20:48 +0000
Message-ID: <589625.r5952188643@nixpkgs.nixlore.dev>
In-Reply-To: <589625@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#pullrequestreview-5952188643
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I mean, I like the base idea, but the deprecation needs further thought, and perhaps discussion as to whether it should be done at all.

As implemented this PR will break all downstream configuration that uses `extraRules` (unless it somehow evades configuring any udev rules, which is probably very uncommon), which I don't think is a good idea. Even if we accept that, the current implementation then has effective deadcode.
