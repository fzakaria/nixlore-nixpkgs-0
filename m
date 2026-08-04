From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: 1.9.2 -> 1.9.3
Date: Tue, 04 Aug 2026 20:32:28 +0000
Message-ID: <548959.r4858697716@nixpkgs.nixlore.dev>
In-Reply-To: <548959@nixpkgs.nixlore.dev>
References: <548959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548959#pullrequestreview-4858697716
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `libadwaita{,.passthru.tests}` build on `x86_64-linux`
- Verified basic functionality of the `adwaita-1-demo` binary on `x86_64-linux`

For each of the reverse dependencies `nautilus`, `gnome-text-editor`, `gnome-tour`:

- Verified that the package builds on `x86_64-linux`
- Verified basic functionality of the corresponding GUI on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
