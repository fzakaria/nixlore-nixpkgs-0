From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Fix support for SQLite (#266761)
Date: Tue, 27 Jan 2026 22:55:00 +0000
Message-ID: <480468.c3807943007@nixpkgs.nixlore.dev>
In-Reply-To: <480468@nixpkgs.nixlore.dev>
References: <480468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480468#issuecomment-3807943007
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, `nixpkgs-review` is now running the `nixosTests.mediawiki.sqlite` test successfully for me with this patch.

My theory is that some other change in nixpkgs between when I created the branch and when I submitted this PR broke something about PHP with SQLite. So it worked when I did `nix-build` on the branch itself but when rebased by `nixpkgs-review` it broke. Some other recent change must have fixed whatever was broken.

I’ll make the requested changes and rebase
