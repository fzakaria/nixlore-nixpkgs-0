From: "rafamadriz" <rafamadriz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jackett: include systemd unit files for linux
Date: Fri, 19 Jun 2026 23:15:46 +0000
Message-ID: <533456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533456
X-GitHub-Login: rafamadriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Jackett](https://github.com/Jackett/Jackett/) is intended to be use as a systemd service in Linux. It would be nice if the units could be provided. The are other packages that provide unit files, like [Syncthing](https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs/by-name/sy/syncthing/package.nix#L87-L97).

Here's the script that it's used by upstream for installing the unit files https://github.com/Jackett/Jackett/blob/master/install_service_systemd.sh.

And for completeness, here's the unit file used by the AUR package https://aur.archlinux.org/cgit/aur.git/tree/jackett.service?h=jackett-bin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533456
