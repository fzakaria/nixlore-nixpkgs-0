From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tectonic{-unwrapped,}: 0.15.0 -> 0.16.9
Date: Sun, 12 Apr 2026 18:21:22 +0000
Message-ID: <509216.r4095504925@nixpkgs.nixlore.dev>
In-Reply-To: <509216@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216#pullrequestreview-4095504925
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Interesting that texpresso has moved off tectonic... Otherwise looking good! However, it might be best to wait a little bit and see how this goes:
- https://github.com/tectonic-typesetting/tectonic/pull/1346

**Update:** also, maybe it is good to add `passthru.tests = tectonic.passthru.tests;` to tectonic-unwrapped? This way, updating the unwrapped drv will trigger ofborg tests for the wrapped tectonic (currently ofborg is not clever enough to run these tests).

Reviewed-by: bryango <bryango@users.noreply.github.com>
