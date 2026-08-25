From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: bump default version to latest stable release 31.1
Date: Tue, 25 Aug 2026 04:25:43 +0000
Message-ID: <556299.rc3849556525@nixpkgs.nixlore.dev>
In-Reply-To: <556299.patch.b4dc1e199d1b@nixpkgs.nixlore.dev>
References: <556299@nixpkgs.nixlore.dev> <556299.patch.b4dc1e199d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556299#discussion_r3849556525
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

I would also [remove][1] top-level `emacs30`, `emacs30-gtk3`, `emacs30-nox` and `emacs30-pgtk` packages and cleanup `default.nix` and `sources.nix`.

[1]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#steps-to-remove-a-package-from-nixpkgs
