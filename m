From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre
Date: Wed, 25 Feb 2026 03:09:38 +0000
Message-ID: <493843.c3956454248@nixpkgs.nixlore.dev>
In-Reply-To: <493843@nixpkgs.nixlore.dev>
References: <493843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493843#issuecomment-3956454248
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To expand on that, QMAKE is set to a derivation that includes `qtbase-setup-hook` (`/nix/store/xkw1b8zpzlrzlbgln2ck3aaa3l0zqcg1-qtbase6-setup-hook/nix-support/setup-hook`), then it tries to find `qmake` at `/nix/store/xkw1b8zpzlrzlbgln2ck3aaa3l0zqcg1-qtbase6-setup-hook/bin/qmake`, which doesn't exist.
