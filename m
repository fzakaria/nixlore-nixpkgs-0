From: "gantoine" <gantoine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Tue, 18 Aug 2026 12:40:03 +0000
Message-ID: <547607.c5328286022@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#issuecomment-5328286022
X-GitHub-Login: gantoine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is supplying your own ScreenScraper dev credentials the expected path for non-container installs, or is there something the packaging should be doing instead

neither? both? this is a limitation of screenscraper's idiotic approach to their API design. essentially the dev credentials can we shared, published or injected in whichever way, as long as they're never commited to a repo or posted online. so i guess the packaging could take the credentials and inject them at build time, the same way we're doing?
