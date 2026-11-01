From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtModule: always add pkg-config to nativeBuildInputs
Date: Sun, 01 Nov 2026 14:52:46 +0000
Message-ID: <581736.rc4436122293@nixpkgs.nixlore.dev>
In-Reply-To: <581736.patch.c2994e7ebf56@nixpkgs.nixlore.dev>
References: <581736@nixpkgs.nixlore.dev> <581736.patch.c2994e7ebf56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581736#discussion_r4436122293
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix

Spotted an improvement in at least 1 package due to this, `qttools` found `Qt6InputSupportPrivate` and the output has an extra binary `kmap2qmap` (`diff <(cd result && find . | sort) <(cd result1 && find . | sort)`)
