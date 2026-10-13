From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildUBoot: skip dts/upstream substitution on U-Boot < 2024.07
Date: Tue, 13 Oct 2026 02:53:12 +0000
Message-ID: <573454.c6137152658@nixpkgs.nixlore.dev>
In-Reply-To: <573454@nixpkgs.nixlore.dev>
References: <573454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573454#issuecomment-6137152658
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested, this resolves usage of the uboot builder for older uboot, used in nixos/nixos-hardware for the spacemit k3.
