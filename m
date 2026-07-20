From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: 11.1.0 -> 11.2.0
Date: Mon, 20 Jul 2026 19:18:40 +0000
Message-ID: <541266.c5026217141@nixpkgs.nixlore.dev>
In-Reply-To: <541266@nixpkgs.nixlore.dev>
References: <541266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541266#issuecomment-5026217141
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, forgot this again.

i can't open ZIM archives either or create them (option doesn't exist).

maybe ZIM archive support is only available in the extra formats plugin as the portable release does not include an executable. unfortunately there's no clear list on support for which formats needs to be provided externally and by which programs/libraries.

i don't know what executable it would even want, i mean libzim only has a shared object library and previously peazip only used executables for external functionality, not shared object files.

in any case, archlinux only includes executables for 7zip, brotli, zstd, unace and upx executables for this version: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=peazip
