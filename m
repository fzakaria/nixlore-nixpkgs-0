From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sun, 03 Aug 2025 11:14:57 +0000
Message-ID: <430267.c3148349617@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3148349617
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a distinction between "lacking some optional features" and "lacking basic functionality and considered unusable by downstream" ("you need downstream", as per https://github.com/NixOS/nixpkgs/pull/430267#pullrequestreview-3081195235).

I don't see "you need downstream" in the logs you linked.  They say "It works, but", and all the buts are about M2 or multiple installations, which are things that plenty of users don't need.

> No, this defconfig is used for M1 **and M2** in downstream U-Boot. It's not obvious, and it will end up in bug reports.

But the attribute is called `ubootAppleM1`… What users are you expecting to be skilled enough to even attempt to put together an AS boot setup rather than using nixos-apple-silicon, but then be confused enough about the difference between M1 and M2 to file bug reports about it?
