From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Tue, 17 Feb 2026 20:08:15 +0000
Message-ID: <491472.c3916838491@nixpkgs.nixlore.dev>
In-Reply-To: <491472@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#issuecomment-3916838491
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, all of `postPatch` needs to go. For some reason, the review diff only removed one line. https://github.com/Stebalien/nixpkgs/blob/6df02716f46cbe41a766583df11b869983de09d0/pkgs/development/python-modules/argostranslate/default.nix#L45-L49

The same goes for the two comments before the (replaced) environment variable.
