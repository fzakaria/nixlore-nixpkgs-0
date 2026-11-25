From: "colinxu2020" <colinxu2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Incorrect licenses
Date: Wed, 25 Nov 2026 13:13:42 +0000
Message-ID: <564638.c7163472203@nixpkgs.nixlore.dev>
In-Reply-To: <564638@nixpkgs.nixlore.dev>
References: <564638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564638#issuecomment-7163472203
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I've found more false positive when going through the list.


426 development/python-modules/open-interpreter/default.nix: already fixed in https://github.com/NixOS/nixpkgs/commit/a06710c80a3f34442909b08b50f8388c8a4d8ca4

427. os-specific/linux/hid-tmff2/default.nix:Kimplul/hid-tmff2: already discussed in https://github.com/Kimplul/hid-tmff2/issues/72, the upstream maintainer recommends using GPL v2 or later

429. development/python-modules/fmpy/default.nix:LLNL/sundials: detected incorrect upstream, actually https://github.com/CATIA-Systems/FMPy/

431. servers/home-assistant/default.nix:MatsNl/pyatag: detected incorrect upstream

433. by-name/wl/wlcs/package.nix:MirServer/wlcs: github detected both GPLv2 and GPLv3, but core source file only use GPLv3, so the GPLv3 decloration is correct.
