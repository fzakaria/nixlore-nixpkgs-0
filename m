From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: set optimize build flags
Date: Mon, 25 May 2026 04:04:49 +0000
Message-ID: <519062.r4354078356@nixpkgs.nixlore.dev>
In-Reply-To: <519062@nixpkgs.nixlore.dev>
References: <519062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519062#pullrequestreview-4354078356
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

BTW, I doubt building `ghostty` in `RelaseFast` will have appreciable performance difference vs the Nixpkgs default `ReleaseSafe` because I *guess* the bottleneck lies in Emacs's rendering.

(To be clear, I am fine with merging this PR after errors are fixed)
