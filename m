From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ai-edge-litert: unbreak
Date: Sun, 05 Jul 2026 13:48:51 +0000
Message-ID: <538661.c4886269547@nixpkgs.nixlore.dev>
In-Reply-To: <538661@nixpkgs.nixlore.dev>
References: <538661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538661#issuecomment-4886269547
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> though I don't use genai stuff which is what I suspect this package is used for

ai-edge-litert is a runtime frigate uses for object detection.

> frigate.tests were run as part of building frigate (during checkPhase, right?)

No, they are in passthru, so they don't get built during the frigate build.

The primary thing in there is `nixosTests.frigate`.
