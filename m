From: "Alxandr" <Alxandr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing configuration profile option for FRR
Date: Sun, 20 Jul 2025 12:37:06 +0000
Message-ID: <426912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426912
X-GitHub-Login: Alxandr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The FRR daemons file accept a few extra parameters that are currently not settable using `services.frr`. The one I need specifially is `frr_profile` (https://github.com/FRRouting/frr/blob/master/tools/etc/frr/daemons#L82-L85).

Maintainer: @woffs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426912
