From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sun, 03 May 2026 05:14:35 +0000
Message-ID: <498612.c4365450754@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4365450754
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so that the resulting debugging signal is easier to understand, right?

Another benefit of having explicit catchable exceptions is ability to traverse all available attributes programatically (like in https://trofi.github.io/posts/309-listing-all-nixpkgs-packages.html ). Otherwise the interpreter just crashes.
