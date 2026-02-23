From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcat: Add updateScript, convert to finalAttrs, drop with lib.maintainers
Date: Mon, 23 Feb 2026 13:48:31 +0000
Message-ID: <486617.c3944890320@nixpkgs.nixlore.dev>
In-Reply-To: <486617@nixpkgs.nixlore.dev>
References: <486617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486617#issuecomment-3944890320
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For future references: having with lib.maintainers valuable when package expected to have more than one maintainer to reduce diff

Changes to maintainers would still be onelines worth of diff, having the lib.maintainers. prefix doesn't seem like a big deal there. And IMO better to minimize withs to avoid its gotchas, not a problem in cases like these but by having less usage throughout the code base helps to signal it should be used sparingly.
