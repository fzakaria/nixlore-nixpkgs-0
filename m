From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Sat, 14 Feb 2026 15:04:22 +0000
Message-ID: <489889.c3902036378@nixpkgs.nixlore.dev>
In-Reply-To: <489889@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#issuecomment-3902036378
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell my tests still work.

This brings me to the next question: Do you have any idea why this was not done in the first place? I always assumed that this might have something to do with importing multiple nixpkgs versions, but sharing the config object between them, and that for that reason it needed to be dumb and not part of the module system.

But I did not find any documentation or comments that clarified this.
