From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: allow maintainers to merge backports
Date: Sat, 01 Nov 2025 18:31:25 +0000
Message-ID: <451324.c3476657060@nixpkgs.nixlore.dev>
In-Reply-To: <451324@nixpkgs.nixlore.dev>
References: <451324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451324#issuecomment-3476657060
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Approvals from nixpkgs-core](https://github.com/NixOS/nixpkgs-merge-bot?tab=readme-ov-file#approving-changes), because this increases the scope of the merge-bot.

Some input from a first discussion with @NixOS/nixpkgs-core:
- Should we add additional checks on top of just checking the author as `nixpkgs-ci`? For example checking for the head branch to be `backport-*`.
- We might want to turn the checkbox in the backport PR template into just a bold hint - because regular maintainers will never be able to check it.
