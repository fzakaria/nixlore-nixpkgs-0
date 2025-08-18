From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-user-share: Fix cross
Date: Mon, 18 Aug 2025 10:59:50 +0000
Message-ID: <434579.r3127847360@nixpkgs.nixlore.dev>
In-Reply-To: <434579@nixpkgs.nixlore.dev>
References: <434579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434579#pullrequestreview-3127847360
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I also noticed that we're doing a debug build of gnome-user-share because of not using `cargoBuildHook`, but it's not critical to fix here

I think that should be `--buildtype=release` in `mesonFlags` plus `CARGO_PROFILE_RELEASE_STRIP = "false"` for consistency
