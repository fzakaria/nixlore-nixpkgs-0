From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.nvidia_x11_open: fix build
Date: Wed, 04 Mar 2026 01:04:14 +0000
Message-ID: <495704.r3886165729@nixpkgs.nixlore.dev>
In-Reply-To: <495704@nixpkgs.nixlore.dev>
References: <495704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495704#pullrequestreview-3886165729
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch has guard `LINUX_VERSION_CODE >= KERNEL_VERSION(6, 19, 0)` for all places it changes so it should be fine to apply to all versions.

Diff LGTM.  Please run nixpkgs-review.
