From: "oeilvert1997" <oeilvert1997@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/librechat: set explicit database name in default MONGO_URI
Date: Wed, 16 Sep 2026 15:03:31 +0000
Message-ID: <563584.c5699671468@nixpkgs.nixlore.dev>
In-Reply-To: <563584@nixpkgs.nixlore.dev>
References: <563584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563584#issuecomment-5699671468
X-GitHub-Login: oeilvert1997
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing to resubmit cleanly — will reopen with a fresh branch.

Sorry for the noise here, and thank you @rrvsh for the thorough review — I ran into some local git/network issues while trying to rebase onto current master that left this branch in a messier state than I'd like to submit. Rather than push a patched-up history, I'll resubmit with a clean branch based on current master, keeping the same approach (localDB.enable/localDB.name submodule, deprecation warning, etc.) that you already reviewed and approved of.
