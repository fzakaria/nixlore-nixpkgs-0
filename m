From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rizin: 0.8.2 -> 0.9.1
Date: Sun, 21 Jun 2026 21:21:25 +0000
Message-ID: <533914.c4763326372@nixpkgs.nixlore.dev>
In-Reply-To: <533914@nixpkgs.nixlore.dev>
References: <533914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533914#issuecomment-4763326372
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pretty sure cutter depends on rizin 0.8.1 ( https://github.com/rizinorg/cutter/releases/tag/v2.4.1 )  and there is no upstream support for rizin 0.9.0 . Cutter has released a 2.5.0RC1( https://github.com/rizinorg/cutter/releases/tag/v2.5.0-rc1).

in general, rizin updater should update all directly dependent packages (rz-ghidra,cutter). We have a very similar issue with radare2 and iaito ( https://github.com/NixOS/nixpkgs/pull/511014 ), there as well both releases are independent and usually the GUI release happens some time after the backend/cli release.
