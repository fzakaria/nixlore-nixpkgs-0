From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] libadwaita: 1.9.1 -> 1.9.2
Date: Sat, 04 Jul 2026 09:19:27 +0000
Message-ID: <538327.r4629262836@nixpkgs.nixlore.dev>
In-Reply-To: <538327@nixpkgs.nixlore.dev>
References: <538327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538327#pullrequestreview-4629262836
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

All tested on `x86_64-linux` and on top of the merge base between `staging-26.05` and `release-26.05` (8fe04bebab9e76b34c94f6966cca025e5b5858ca at the time of writing).

Reviewed-by: thunze <thunze@users.noreply.github.com>
