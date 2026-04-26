From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Set mmap ASLR entropy dynamically
Date: Sun, 26 Apr 2026 21:32:44 +0000
Message-ID: <513771.c4323049354@nixpkgs.nixlore.dev>
In-Reply-To: <513771@nixpkgs.nixlore.dev>
References: <513771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513771#issuecomment-4323049354
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we just set the `ARCH_MMAP_RND_BITS` default appropriately in the relevant Kconfigs instead? (I wonder if there’s a good reason to not just have that be `ARCH_MMAP_RND_BITS_MAX`…)
