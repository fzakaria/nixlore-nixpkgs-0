From: "pmakholm" <pmakholm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 21 Oct 2026 15:57:55 +0000
Message-ID: <575192.c6320371262@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6320371262
X-GitHub-Login: pmakholm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>      The VirtualBox build fails because 'vboxdrv.ko.cer', 'vboxnetflt.ko.cer', and 'vboxnetadp.ko.cer' are missing.

I think this is fixed in master: https://github.com/NixOS/nixpkgs/commit/7bd4fa646a083b3ef3091f9ca361ef826e9081cc
