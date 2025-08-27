From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: 5.4 -> 6.0
Date: Wed, 27 Aug 2025 15:40:08 +0000
Message-ID: <436212.c3228722344@nixpkgs.nixlore.dev>
In-Reply-To: <436212@nixpkgs.nixlore.dev>
References: <436212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436212#issuecomment-3228722344
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it means we can drop the `checkPhase`, it's now pointless.

Some tests are still executed by this phase when I'm building the derivation.
