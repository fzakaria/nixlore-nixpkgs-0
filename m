From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: allow seeing the display for nspawn container tests in interactive mode
Date: Wed, 15 Apr 2026 08:54:48 +0000
Message-ID: <510228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510228
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per #478109, support for container-based testing has been added to NixOS.
a feature useful for debugging that was part of QEMU's interactive test driver tho has been the ability to see the nodes' display - a feature not currently implemented for the container-based test driver.

as such, a potential enhancement for the container-based test driver would seem to add such support.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510228
