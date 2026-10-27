From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hime: remove
Date: Tue, 27 Oct 2026 09:50:45 +0000
Message-ID: <499264.c6438700423@nixpkgs.nixlore.dev>
In-Reply-To: <499264@nixpkgs.nixlore.dev>
References: <499264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499264#issuecomment-6438700423
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @yanganto . Do you want to finish this?

`hime` is broken since 2025-12-16 (https://hydra.nixos.org/job/nixpkgs/unstable/hime.aarch64-linux, https://hydra.nixos.org/job/nixpkgs/unstable/hime.x86_64-linux), depends on deprecated `gtk2` which we are trying to remove (https://github.com/NixOS/nixpkgs/issues/410814), is unmaintained upstream (last release 2020-11-08, last commit 2023-12-21), and you (the package maintainer) said this was unused, with both `fcitx-anthy` and `fcitx-array` being available now.

As far as i can tell, this only needs a release notes entry (for the module removal, thus in NixOS release notes at `nixos/doc/manual/release-notes/rl-2611.section.md`) and alias (in `pkgs/top-level/aliases.nix`). Release notes should point out these reasons and available alternatives, but I'd really like this to happen.
