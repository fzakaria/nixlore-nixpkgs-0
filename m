From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: bump default version to latest stable release 31.1
Date: Wed, 26 Aug 2026 03:59:55 +0000
Message-ID: <556299.r5026634581@nixpkgs.nixlore.dev>
In-Reply-To: <556299@nixpkgs.nixlore.dev>
References: <556299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556299#pullrequestreview-5026634581
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I find that hydra also [fails][1] to fetch `src` of Emacs 31.  I have asked hydra admins to restart Emacs 31 jobs in "NixOS Infrastructure" matrix room.

Before merging this PR, we should make sure Emacs 31 `src` has been cached.

[1]: https://hydra.nixos.org/build/343096466
