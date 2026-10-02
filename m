From: "jacques-ivy" <jacques-ivy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minimal iso doesn't appear to work in bhyve
Date: Fri, 02 Oct 2026 06:43:15 +0000
Message-ID: <569320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569320
X-GitHub-Login: jacques-ivy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to create a nixos vm with vm-bhyve. I created a new vm, gave it 8 cores on one cpu socket and 32gb of ram (so resources should not be an issue) and did `vm install myvm nixos-minimal.iso` I get through the bootloader fine but systemd times out on trying to find /dev/disk/by-label/<label of minimal iso>
From what I could gather from the recovery console:
- /dev/sr0 is there and has the correct label based on blkid output
- the /dev/disk/by-label folder does not exist.

I used the latest-minimal x86_64 iso from the website (latest being 26.05 as of writing this)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569320
