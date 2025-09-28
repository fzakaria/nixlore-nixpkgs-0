From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update mangayomi to latest version
Date: Sun, 28 Sep 2025 11:17:21 +0000
Message-ID: <446851.c3342963728@nixpkgs.nixlore.dev>
In-Reply-To: <446851@nixpkgs.nixlore.dev>
References: <446851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446851#issuecomment-3342963728
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thank you for your first contribution. I see you bumped the version number, but that by itself is unfortunately not enough. You will need to update the source hash for the main project and dependencies, take a look into the other files for that package.

This package is not a straightforward version bump.

Also please follow naming conventions for the commit/PR:

`mangayomi: 0.6.35 -> 0.6.5`

I actually found an open PR for this, please take a look: https://github.com/NixOS/nixpkgs/pull/439054
