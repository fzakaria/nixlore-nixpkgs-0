From: "tbracquart" <tbracquart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: add openFirewall option
Date: Sun, 19 Jul 2026 19:48:56 +0000
Message-ID: <543442.c5017143263@nixpkgs.nixlore.dev>
In-Reply-To: <543442@nixpkgs.nixlore.dev>
References: <543442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543442#issuecomment-5017143263
X-GitHub-Login: tbracquart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, and thank you for checking.

The branch-check bot flagged this because the PR touches
`nixos/tests/all-tests.nix`. The change there is just removing a line
(the test was dropped per the review feedback above), not adding a new
one — so it shouldn't trigger the mass rebuild the bot is warning about.

Happy to retarget to staging if that's still preferred, just let me know.
