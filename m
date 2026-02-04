From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: bump electron to v39
Date: Wed, 04 Feb 2026 04:56:58 +0000
Message-ID: <486574.c3845281979@nixpkgs.nixlore.dev>
In-Reply-To: <486574@nixpkgs.nixlore.dev>
References: <486574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486574#issuecomment-3845281979
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tebriel  Thank you for the detailed comment and for the work on the upstream fix.

Regarding the Electron version, that’s a valid concern. I initially assumed Electron upgrades would mostly be Chromium/runtime changes, but after looking into it a bit more, it’s clear there can be quite a few breaking changes between major versions.

So I agree it makes sense to pin explicitly to the target version (Electron 39) to avoid unexpected issues.
