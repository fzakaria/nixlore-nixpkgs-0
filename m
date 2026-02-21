From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Sat, 21 Feb 2026 14:57:24 +0000
Message-ID: <485667.c3938916535@nixpkgs.nixlore.dev>
In-Reply-To: <485667@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#issuecomment-3938916535
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea is to not make kernel/Python/etc. multi-version thing, but to just have a cached binary ready to be used, if necessary. That means going to https://search.nixos.org/packages, finding the package, finding the platform, finding the version needed, and using the pinned commit that has the cached binary in whatever Typst-related setup/environment you have.

You can see the compatibility in https://typst-community.github.io/tytanic/reference/compat.html. Typst v0.13 was the latest version in Q3 2025, so it's not that old yet, and definitely not everyone is switching to the latest right away.

A lot of packages don't need to migrate to v0.14 from v0.13, so for them Tytanic v0.2.2 would still work fine, and could be actually using the old version of the tool. Which means v0.2.2 is still in "active" use, so to speak.
