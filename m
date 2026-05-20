From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krita: dealing with PyQt6 6.11
Date: Wed, 20 May 2026 08:43:47 +0000
Message-ID: <522183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522183
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`krita` [fails to build](https://hydra.nixos.org/build/328984871).  That's on the `staging-next` branch but soon to come to master/unstable and 26.05.

By a simple patch I could make it build, but it would crash during startup.  More investigation is needed, probably around https://invent.kde.org/graphics/krita/-/merge_requests/2757

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522183
