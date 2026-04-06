From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: convert boot.postBootCommands that load the nix DB to systemd services
Date: Mon, 06 Apr 2026 04:56:28 +0000
Message-ID: <496852.c4190414517@nixpkgs.nixlore.dev>
In-Reply-To: <496852@nixpkgs.nixlore.dev>
References: <496852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496852#issuecomment-4190414517
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I ran all the installer VM tests locally, 34 out of 37 succeeded, the 3 failing ones (switchToByAttr, switchFromByAttrToFlake, fullDiskEncryption)  are also broken on master.
