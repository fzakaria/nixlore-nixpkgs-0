From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel xe video card driver: probe with driver xe failed with error -105
Date: Mon, 06 Oct 2025 04:11:14 +0000
Message-ID: <448998.c3369854713@nixpkgs.nixlore.dev>
In-Reply-To: <448998@nixpkgs.nixlore.dev>
References: <448998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448998#issuecomment-3369854713
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd explicitly specify the device to probe for Arc cards.

https://discourse.nixos.org/t/unable-to-start-steam/70152/6

https://wiki.archlinux.org/title/Intel_graphics#Testing_the_new_experimental_Xe_driver seems to agree with me here.
