From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 14:27:10 +0000
Message-ID: <559623.c5572071279@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5572071279
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I submitted [audacity/audacity#12026](https://github.com/audacity/audacity/pull/12026) to restore the switch. This PR consumes the commit with `fetchpatch2` and disables bundling on Darwin. Nix keeps Qt dependencies in the store and wraps the application.

I don't think disable bundling is a good idea, as most users wouldn't expect to open Audacity from the terminal, but rather from Spotlight. Could you check if it's possible to keep the bundling?
