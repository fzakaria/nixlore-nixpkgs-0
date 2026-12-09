From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aggregateModules: Fix no-module case
Date: Wed, 09 Dec 2026 14:28:41 +0000
Message-ID: <579390.c7554280297@nixpkgs.nixlore.dev>
In-Reply-To: <579390@nixpkgs.nixlore.dev>
References: <579390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579390#issuecomment-7554280297
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I didn't see that PR. It does includes the same fix as this one, as well as additional fixes for users of `pkgs.buildLinux` (it seems). With `pkgs.linuxManualConfig` (which I was using), it was already possible to build a kernel with `CONFIG_MODULES=n` before the regression in 4c2edecc43ffdb7b8d1ae80a2872e436fdd34b67.
