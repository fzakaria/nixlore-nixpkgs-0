From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: use /bin/sh as default shell
Date: Sun, 10 Aug 2025 13:45:07 +0000
Message-ID: <432117.c3172643440@nixpkgs.nixlore.dev>
In-Reply-To: <432117@nixpkgs.nixlore.dev>
References: <432117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432117#issuecomment-3172643440
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry picked this change onto master and ran these tests:

- login
- pam-file-contents
- pam-oath-login
- pam-u2f
- pam-ussh
- sssd-ldap

Also cross compiled from x86 to aarch64 via `pkgs.pkgsCross.aarch64-multiplatform.shadow`

pam-zfs-key is broken on master.
