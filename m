From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ai-edge-litert: unbreak
Date: Sun, 05 Jul 2026 13:37:45 +0000
Message-ID: <538661.c4886238134@nixpkgs.nixlore.dev>
In-Reply-To: <538661@nixpkgs.nixlore.dev>
References: <538661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538661#issuecomment-4886238134
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are none. Can you run frigate.tests instead?

There's the import test. `frigate.tests` were run as part of building frigate (during `checkPhase`, right?) and I went above that and tested frigate in practice which also seems to work fine. This was marked accordingly in the PR description.
