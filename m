From: "camuward" <camuward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nvidia: add suspend-then-hibernate systemd service
Date: Mon, 02 Feb 2026 09:40:41 +0000
Message-ID: <440422.rc2753431351@nixpkgs.nixlore.dev>
In-Reply-To: <440422.patch.653bb068a136@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev> <440422.patch.653bb068a136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422#discussion_r2753431351
X-GitHub-Login: camuward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix

not sure if it matters (possibly for systems that have `hardware.nvidia` but no actual nvidia card present?), but upstream has these all as `wantedBy` instead
