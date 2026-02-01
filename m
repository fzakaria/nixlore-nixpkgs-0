From: "roquess" <roquess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add TuringDB package
Date: Sun, 01 Feb 2026 17:01:07 +0000
Message-ID: <485413.c3831409024@nixpkgs.nixlore.dev>
In-Reply-To: <485413@nixpkgs.nixlore.dev>
References: <485413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485413#issuecomment-3831409024
X-GitHub-Login: roquess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, 

I have implemented all the requested changes:
  - Updated formatting with nixfmt (switched to new syntax with commas)
  - Changed from rec to finalAttrs for the derivation
  - Updated to version v1.20 of the project
  - Added env. prefix for NIX_CFLAGS_COMPILE
  - Added a comment explaining why checks are disabled
  - Removed with lib; from meta and added lib. prefixes
  - Removed the entry in all-packages.nix (not needed with pkgs/by-name)
  - Removed the addition to .gitignore

The PR should now be ready for another review.

Thank you for your constructive feedback.
