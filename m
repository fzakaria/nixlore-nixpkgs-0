From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: revert throw
Date: Sat, 01 Nov 2025 18:47:36 +0000
Message-ID: <457521.rc2483848315@nixpkgs.nixlore.dev>
In-Reply-To: <457521.rc2483821830@nixpkgs.nixlore.dev>
References: <457521@nixpkgs.nixlore.dev> <457521.rc2483821830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457521#discussion_r2483848315
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

I prefer removing it too.

The purpose of throw is precisely to break user config and force they to fix it, with the plus of being graceful.
But being graceful to user became being annoying to us packagers. Let's remove it and optionally make some announcement.
