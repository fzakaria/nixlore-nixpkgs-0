From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.pop-shell: support GNOME 51
Date: Mon, 09 Nov 2026 22:27:00 +0000
Message-ID: <585443.r5833723483@nixpkgs.nixlore.dev>
In-Reply-To: <585443@nixpkgs.nixlore.dev>
References: <585443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585443#pullrequestreview-5833723483
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Noticed a few things that are still broken, e.g. the "Floating Window Exceptions" require a missing Gtk3 typelib (but that's not a regression, see https://github.com/NixOS/nixpkgs/pull/560511#pullrequestreview-5188101551) and the search turns up no results for me whatsoever, but maybe this is still preferable to having no patch at all for GNOME 51
- Verified that the extension builds on `x86_64-linux` and `aarch64-linux`
- Verified basic functionality of the extension on `x86_64-linux`
