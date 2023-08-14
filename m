From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/installer/tools: refactor to allow overriding installer tools.
Date: Mon, 14 Aug 2023 10:31:26 +0000
Message-ID: <249092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249092
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

We turn the different installer tools into options so that they can be enabled/disabled individually and so that the corresponding packages can be specified or overridden.

This was extracted from #238557 as this part of that PR can probably be merged with less discussion while I rework the second part separately.

I also improved the nixos test to properly test the new options.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/249092
base-commit: a6650ac9865dfde7018173f1edb87d10ef7bcdf9
