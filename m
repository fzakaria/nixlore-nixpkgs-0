From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] emacs: bump elisp packages
Date: Mon, 01 Dec 2025 00:02:49 +0000
Message-ID: <466392.c3593939153@nixpkgs.nixlore.dev>
In-Reply-To: <466392@nixpkgs.nixlore.dev>
References: <466392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466392#issuecomment-3593939153
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New build failures of this bump:
- [x] emacs-ac-rtags-2.41-unstable-2025-11-19.drv
- [x] emacs-company-rtags-2.41-unstable-2025-11-19.drv
- [x] emacs-flycheck-rtags-2.41-unstable-2025-11-19.drv
- [x] emacs-gnosis-20251108.939.drv
- [x] emacs-helm-rtags-2.41-unstable-2025-11-19.drv
- [x] emacs-ivy-rtags-2.41-unstable-2025-11-19.drv
- [x] emacs-malinka-20171202.1021.drv
- [x] emacs-mu4e-walk-20251128.1525.drv
- [x] emacs-nordic-night-theme-20251129.409.drv: [reported](https://codeberg.org/ashton314/nordic-night/issues/7) to upstream
- [x] emacs-rtags-2.41-unstable-2025-11-19.drv
- [x] emacs-sdml-mode-20251030.1814.drv
- [x] emacs-tramp-2.8.0.4.drv
- [x] emacs-tramp-auto-auth-20191027.1419.drv
- [x] emacs-ws-butler-20250310.205.drv
- [x] emacs-yatex-20250224.1034.drv: cannot download src, leave it broken

I have fixed them all.
