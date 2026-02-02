From: "camuward" <camuward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nvidia: add suspend-then-hibernate systemd service
Date: Mon, 02 Feb 2026 09:47:17 +0000
Message-ID: <440422.rc2753459297@nixpkgs.nixlore.dev>
In-Reply-To: <440422.patch.653bb068a136@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev> <440422.patch.653bb068a136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422#discussion_r2753459297
X-GitHub-Login: camuward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix

possibly also needs something like `environment.etc."systemd/system-sleep/nvidia".source = "${nvidia_x11.out}/lib/systemd/system-sleep/nvidia"` -- it won't be automatically picked up, due to https://github.com/NixOS/nixpkgs/issues/81136
