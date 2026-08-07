From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacsPackages.manualPackages: update on 2025-12-06
Date: Fri, 07 Aug 2026 20:46:54 +0000
Message-ID: <468382.r4886447002@nixpkgs.nixlore.dev>
In-Reply-To: <468382@nixpkgs.nixlore.dev>
References: <468382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468382#pullrequestreview-4886447002
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, merged at [Whose PR Is It Anyway](https://cfp.nix.vegas/2026/talk/YFNN7C/)

`nix-build -A emacsPackages.manualPackages.notdeft -A emacsPackages.manualPackages.straight -A  emacsPackages.manualPackages.emacs-application-framework -A emacsPackages.manualPackages.git-undo -A emacsPackages.manualPackages.elpaca -A emacsPackages.manualPackages.eaf-pyqterminal -A emacsPackages.manualPackages.eaf-map -A emacsPackages.manualPackages.eaf-browser`

```
/nix/store/f1b63zwq7da5kca2hp3ais7syg4r42jn-emacs-notdeft-0-unstable-2025-06-14
/nix/store/17ibx6il4c4n9h6n8j0rylzsx45al709-emacs-straight-0-unstable-2025-11-21
/nix/store/j2kmn085wws6bxfhwyqw5cayhpa3700q-emacs-eaf-0-unstable-2025-08-29
/nix/store/ii2jn3hv856y1flm4z0yicxivmn0wi8p-emacs-git-undo-0-unstable-2025-09-22
/nix/store/39071fxs26h2c3zdb8dp5qczazvxr6k1-emacs-elpaca-0-unstable-2025-11-06
/nix/store/ca1x1qdrfaxcgv4g9vdq2fpwq3dyin6x-emacs-eaf-pyqterminal-0-unstable-2025-10-19
/nix/store/5d94xby3wrzwgm39ay42377lb4y5nf34-emacs-eaf-map-0-unstable-2025-07-26
/nix/store/n6zhyxpxfk5giwbhsm8vr38bg02yrcfb-emacs-eaf-browser-0-unstable-2025-06-13
```
