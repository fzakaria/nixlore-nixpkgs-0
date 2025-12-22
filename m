From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cross.nix: test cross compilation to ppc32
Date: Mon, 22 Dec 2025 22:26:36 +0000
Message-ID: <443235.c3684403728@nixpkgs.nixlore.dev>
In-Reply-To: <443235@nixpkgs.nixlore.dev>
References: <443235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443235#issuecomment-3684403728
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you rebase it on master, then you can add that nicely into the new section labeled Linux on POWER, since most other 32-bit targets are also bundled together with their 64-bit ones. :)

https://github.com/NixOS/nixpkgs/blob/b1703f49e5e86c2da525d84d13a49b656121284c/pkgs/top-level/release-cross.nix#L259-L264
