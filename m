From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sun, 05 Apr 2026 06:59:30 +0000
Message-ID: <500971.rc3036509979@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc3035950316@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc3035950316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3036509979
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py

on the one hand there is the `git mv`, on the other hand it's much more ergonomic during development to have all files that belong to the actual tool without the extra stuff in one folder. Especially because you don't have to explain black, mypy, and pytest, which files to ignore.

I understand preserving blame history is useful, but is it more useful than tool ergonomy while maintaining the app?
