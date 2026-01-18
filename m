From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.plasma-bigscreen: init at unstable-2025-07-25
Date: Sun, 18 Jan 2026 03:49:29 +0000
Message-ID: <428353.c3764872401@nixpkgs.nixlore.dev>
In-Reply-To: <428353@nixpkgs.nixlore.dev>
References: <428353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428353#issuecomment-3764872401
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to get this working in newer versions of nixpkgs (with qt 6.10+) i had to apply an additional patch to the repo.
https://github.com/itzTheMeow/dotfiles/blob/972da8c09b9103fc9223df42761ec1eeab177c88/pkgs/plasma-bigscreen.nix#L69
This is based off of @TheSunCat's VM and also builds newer commits from the bigscreen repo.
