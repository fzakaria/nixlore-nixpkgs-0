From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sat, 01 Nov 2025 16:42:45 +0000
Message-ID: <451168.c3476548319@nixpkgs.nixlore.dev>
In-Reply-To: <451168@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#issuecomment-3476548319
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new bot had its first successful merge in https://github.com/NixOS/nixpkgs/pull/457465.

The bot will also react to PRs that the old merge bot had previously been asked to merge, but failed. Some examples are:
- https://github.com/NixOS/nixpkgs/pull/455776#issuecomment-3476474702
- https://github.com/NixOS/nixpkgs/pull/457336#issuecomment-3476474662

This will happen once, because the new bot doesn't recognize the old bot's comments. Not a problem.
