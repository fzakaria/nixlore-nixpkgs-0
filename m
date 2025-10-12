From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: build using perl from host pkgs
Date: Sun, 12 Oct 2025 16:33:06 +0000
Message-ID: <451384.r3329084178@nixpkgs.nixlore.dev>
In-Reply-To: <451384@nixpkgs.nixlore.dev>
References: <451384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451384#pullrequestreview-3329084178
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When cross-compiling between different cpu architectures (for example x86_64 -> aarch64) the build machine can not necessarily execute the perl from host pkgs, making this fundamentially broken
