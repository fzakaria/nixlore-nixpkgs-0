From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Thu, 28 Aug 2025 19:17:46 +0000
Message-ID: <431973.c3234663920@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3234663920
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can cherry-pick this if it's convenient: [7f562d1](https://github.com/NixOS/nixpkgs/commit/7f562d15f61c9699b74ac90f4bda9677c9a6af49)

tysm!!

edit: to save others some time, the justification for the upstream revert was: "due to breaking internal tests and cuda 12.4 builds still used in CI https://github.com/pytorch/pytorch/pull/153784#issuecomment-3001702310"
