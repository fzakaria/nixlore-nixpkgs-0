From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Set mmap ASLR entropy dynamically
Date: Thu, 30 Apr 2026 23:19:47 +0000
Message-ID: <513771.c4356819800@nixpkgs.nixlore.dev>
In-Reply-To: <513771@nixpkgs.nixlore.dev>
References: <513771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513771#issuecomment-4356819800
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Um, this change is now breaking the build on LoongArch in [our downstream fork](https://github.com/loongson-community/nixpkgs/tree/loong-master) (`HAVE_ARCH_MMAP_RND_COMPAT_BITS` is not set). What would be the best way to fix this?
