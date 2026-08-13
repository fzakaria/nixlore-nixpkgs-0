From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] free5gc: init; linuxKernel.packages.linux_6_6.gtp5g: init at 0.10.2
Date: Thu, 13 Aug 2026 08:20:33 +0000
Message-ID: <513782.c5277848126@nixpkgs.nixlore.dev>
In-Reply-To: <513782@nixpkgs.nixlore.dev>
References: <513782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513782#issuecomment-5277848126
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gtp5g kernel module may be fixable for 6_12, 6_18 and 7_1 (According to their README for RHEL8 this should work up to 7_0). But I wasn't able to adjust the Makefile correctly, so for now i marked those version as broken. I could need some assistance with this.
