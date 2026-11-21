From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: add boot.kernelPackagesExtensions option
Date: Sat, 21 Nov 2026 03:59:57 +0000
Message-ID: <587909.r6002689727@nixpkgs.nixlore.dev>
In-Reply-To: <587909@nixpkgs.nixlore.dev>
References: <587909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587909#pullrequestreview-6002689727
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> This option allows for modifying boot.kernelPackages without using nixpkgs.overlay.

> This is useful when setting nixpkgs.overlays is not desirable, such as when using a read-only nixpkgs package set.

Don't think this is a good idea and also not sure about setting precedent for options like this elsewhere in the tree. TBH seems like a solution for self imposed problem? @NixOS/linux-kernel?
