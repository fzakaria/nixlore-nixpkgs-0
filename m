From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] libadwaita: 1.9.2 -> 1.9.3
Date: Tue, 04 Aug 2026 21:25:40 +0000
Message-ID: <549289.r4859107989@nixpkgs.nixlore.dev>
In-Reply-To: <549289@nixpkgs.nixlore.dev>
References: <549289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549289#pullrequestreview-4859107989
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that all of `libadwaita{,.passthru.tests}` build
- Verified basic functionality of the `adwaita-1-demo` binary

For each of the reverse dependencies `nautilus`, `gnome-text-editor`, `gnome-tour`:

- Verified that the package builds
- Verified basic functionality of the corresponding GUI

All tested on `x86_64-linux` and on top of the merge base between `staging-26.05` and `release-26.05` (e8e60dcd86d030beb1e0fe10b9220dabcb6eeb6f at the time of writing).

Reviewed-by: thunze <thunze@users.noreply.github.com>
