From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.49 -> 4.0.50
Date: Sun, 08 Nov 2026 08:55:15 +0000
Message-ID: <581950.r5817271916@nixpkgs.nixlore.dev>
In-Reply-To: <581950@nixpkgs.nixlore.dev>
References: <581950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581950#pullrequestreview-5817271916
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Source hash matches the ftp.gnu.org tarball (`sha256-86WObPwmNLA8JARCVI47ABA2kjV6/Cjh5xBHRN1keLU=`), and the `.sig` is a good signature by Alain Knaff (gnu-keyring).
- [x] Upstream diff 4.0.49 -> 4.0.50: the only code change is in `vfat.c` (`parse_vses` now rejects a VFAT long-name entry with sequence id 0). The rest is version strings, man dates and regenerated autoconf files.
- [x] nixfmt passes.
- [x] Builds: mtools (with its check phase), syslinux, fwup, wimlib and fwanalyzer.
- [x] `mtools --version` prints 4.0.50; `mformat`, `mcopy` (long file name), `mmd`, `mdir`, `mtype` and `mdel` work on a 1.44 MB image.

release-26.05 and release-25.11 still have 4.0.49, so this security fix could use the backport labels.

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
