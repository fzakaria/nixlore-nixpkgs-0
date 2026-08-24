From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openterface-qt: 0.5.28 -> 0.5.31, change udev rules
Date: Mon, 24 Aug 2026 07:28:54 +0000
Message-ID: <555857.c5392030675@nixpkgs.nixlore.dev>
In-Reply-To: <555857@nixpkgs.nixlore.dev>
References: <555857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555857#issuecomment-5392030675
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would appear this doesn't yet support newer openterface devices:

[nix-shell:~]$  lsusb | grep -iE 'macrosilicon|openterface|qinheng'
Bus 002 Device 012: ID 345f:2132 MACROSILICON Openterface
Bus 003 Device 018: ID 1a86:fe0c QinHeng Electronics USB Serial
