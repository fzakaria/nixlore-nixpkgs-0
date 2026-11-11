From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome-keyring: drop cap_ipc_lock wrapper
Date: Wed, 11 Nov 2026 13:24:24 +0000
Message-ID: <579163.c6797022430@nixpkgs.nixlore.dev>
In-Reply-To: <579163@nixpkgs.nixlore.dev>
References: <579163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579163#issuecomment-6797022430
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/pull/586703 builds gnome-keyring's systemd user units. It adds `gnome-keyring-daemon.service` to the `useWrappedDaemon` substitution in `postFixup`, next to the D-Bus and autostart files. The two PRs conflict in `pkgs/by-name/gn/gnome-keyring/package.nix`, so whichever merges second needs a rebase.
