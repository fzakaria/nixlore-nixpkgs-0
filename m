From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Tue, 21 Jul 2026 00:01:21 +0000
Message-ID: <543561.r4739913170@nixpkgs.nixlore.dev>
In-Reply-To: <543561@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#pullrequestreview-4739913170
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not seeing any issues here anymore that would block a merge from my POV. Great work, thank you! :)

- Diff LGTM
- Verified that all of `gnomeExtensions` and `nixosTests.gnome-extensions` build on `x86_64-linux`
- Verified basic functionality of all manually updated/changed extensions in a VM (`x86_64-linux`)
- Verified that all manually packaged extensions that were dropped are unmaintained upstream and/or sufficiently broken and their aliases don't shadow any automatically packaged extensions
- Verified basic functionality of scraping via `update-extensions.py` (i.e., first step of the update script) on `x86_64-linux`, both when a cached index is present and when no cached index is present

Reviewed-by: thunze <thunze@users.noreply.github.com>
