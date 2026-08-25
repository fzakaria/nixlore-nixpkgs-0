From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: bump default version to latest stable release 31.1
Date: Tue, 25 Aug 2026 10:06:56 +0000
Message-ID: <556299.c5408839513@nixpkgs.nixlore.dev>
In-Reply-To: <556299@nixpkgs.nixlore.dev>
References: <556299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556299#issuecomment-5408839513
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are elisp packages that build with Emacs 30 but fail to build with Emacs 31:

- emacs-daselt-20260626.1859.drv
- emacs-elsa-20250717.1205.drv
- emacs-flycheck-drstring-20200210.1903.drv
- emacs-nu-mode-20250211.1243.drv
- emacs-ob-swiftui-20251023.1031.drv
- emacs-pamparam-20210105.1513.drv
- emacs-swift-helpful-20220707.846.drv
- emacs-swift-mode-20260801.1244.drv

The list is short so I think we can deal with them later after merging this PR.
