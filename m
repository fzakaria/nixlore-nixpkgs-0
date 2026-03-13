From: "Celio Grand" <celiogrand@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatbox: enable native Wayland support
Date: Fri, 13 Mar 2026 04:22:49 +0000
Message-ID: <499464.patch.24f682b3875e@nixpkgs.nixlore.dev>
In-Reply-To: <499464@nixpkgs.nixlore.dev>
References: <499464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499464/commits/24f682b3875e0a27503d88489a91ac3e466c2f89
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chatbox needs explicit Electron flags to run in native Wayland mode.
The wrapper now checks NIXOS_OZONE_WL and WAYLAND_DISPLAY environment
variables to conditionally enable --enable-features=UseOzonePlatform,WaylandWindowDecorations
and --ozone-platform-hint=wayland only when running on Wayland.

Resolves: #499139
---
[nixlore: this commit changes 51403 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/24f682b3875e0a27503d88489a91ac3e466c2f89.patch
