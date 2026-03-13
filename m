From: "Quincunx271" <Quincunx271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild list-generations -p <profile>` no longer works.
Date: Fri, 13 Mar 2026 05:35:40 +0000
Message-ID: <499474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499474
X-GitHub-Login: Quincunx271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use an alternate profile `-p test` with `nixos-rebuild` to ensure I always have a bootable system. Last year, `nixos-rebuild list-generations -p test` would list the generations of the test profile, but this year, it's fully empty.

I can get the same information through `ls -l /nix/var/nix/profiles/system-profiles/`, but I like the output of `nixos-rebuild list-generations`.

I'm on the stable branch of nixpkgs (25.11).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499474
