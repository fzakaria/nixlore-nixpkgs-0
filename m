From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: generate hwdb.bin with a stable --root
Date: Mon, 07 Sep 2026 10:20:14 +0000
Message-ID: <559306.c5569154171@nixpkgs.nixlore.dev>
In-Reply-To: <559306@nixpkgs.nixlore.dev>
References: <559306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559306#issuecomment-5569154171
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already fixed upstream in https://github.com/systemd/systemd/pull/43062 and backported. Unstable already has the backport, we just need 260.4 on stable I think. So getting https://github.com/NixOS/nixpkgs/pull/558350 merged would be the proper fix.
