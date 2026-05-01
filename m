From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Set mmap ASLR entropy dynamically
Date: Fri, 01 May 2026 14:45:40 +0000
Message-ID: <513771.c4359844184@nixpkgs.nixlore.dev>
In-Reply-To: <513771@nixpkgs.nixlore.dev>
References: <513771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513771#issuecomment-4359844184
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All 32-bit architectures lack `CONFIG_ARCH_MMAP_RND_COMPAT_BITS_MAX` as well, since this option is for 32-bit compatibility on 64-bit architectures.
