From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: add darwin support
Date: Fri, 20 Feb 2026 20:56:11 +0000
Message-ID: <491588.r3834162484@nixpkgs.nixlore.dev>
In-Reply-To: <491588@nixpkgs.nixlore.dev>
References: <491588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491588#pullrequestreview-3834162484
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you squash `signal-webrtc: fix darwin build` and `signal-webrtc: fix darwin build with nix clang toolchain` and change them to start with `signal-desktop.webrtc: ...`?

Also maybe squash `signal-desktop: build fs-xattr and disable npmRebuild on all platforms` into `signal-desktop: add Darwin packaging support`?
