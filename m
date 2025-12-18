From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python3Packages.filelock: fix TOCTOU symlink vulnerability
Date: Thu, 18 Dec 2025 01:28:26 +0000
Message-ID: <471844.c3667894933@nixpkgs.nixlore.dev>
In-Reply-To: <471844@nixpkgs.nixlore.dev>
References: <471844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471844#issuecomment-3667894933
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is de facto fast-forward from 3.20.0 to 3.20.1, which only contains this patch. You can therefore backport the version bump, since it contains no breaking changes.

The patch application is only relevant for nixos-25.05.
