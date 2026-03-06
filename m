From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.nvidia_x11_open: fix build
Date: Fri, 06 Mar 2026 21:13:02 +0000
Message-ID: <495704.c4014189444@nixpkgs.nixlore.dev>
In-Reply-To: <495704@nixpkgs.nixlore.dev>
References: <495704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495704#issuecomment-4014189444
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, version 595.45.04 (https://github.com/NVIDIA/open-gpu-kernel-modules/releases/tag/595.45.04) was released, which seems to fix this build failure (https://github.com/NVIDIA/open-gpu-kernel-modules/compare/590.48.01...595.45.04#diff-32da369dcd8cd223fa47c8b86028f1a7572ed699c33f2057f4702e4b36f13dd5R1383).

EDIT: not related to the stable drivers. Also, a PR has already been merged to update the beta drivers.
