From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tectonic{-unwrapped,}: 0.15.0 -> 0.16.9
Date: Mon, 13 Apr 2026 08:08:52 +0000
Message-ID: <509216.c4234807019@nixpkgs.nixlore.dev>
In-Reply-To: <509216@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216#issuecomment-4234807019
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Update:** also, maybe it is good to add `passthru.tests = tectonic.passthru.tests;` to tectonic-unwrapped? This way, updating the unwrapped drv will trigger ofborg tests for the wrapped tectonic (currently ofborg is not clever enough to run these tests).

Good Idea! I fixed it in a separate commit, along with another separate semantic commit.

Other then that I found 2 more small issues with the previous changes, and I fixed them.
