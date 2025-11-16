From: "Parth" <Parth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-25.05] lockbook-desktop: 25.10.23 -> 25.11.11"
Date: Sun, 16 Nov 2025 21:12:46 +0000
Message-ID: <462378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462378
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#460999

Hey @SigmaSquadron I was wrong, and it is broken on 1.86 -- It's fine on `unstable` which is how I tested, which is obviously incorrect. In the future I'll do the pr review tool when we add a dependency (like we did with Hayro)-- we generally don't use any of the more recent features. We're also probably going to pin our project to whatever is on nix-stable so we have a more accurate representation of what works via our CI upstream.

Excuses aside, is this the right way to restore the `stable` channel?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/462378
base-commit: 416bd79ddf6c5c5937a7cd77438357400bfcdf8a
