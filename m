From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/image/repart: flaky reproducibility with erofs and squashfs
Date: Mon, 17 Aug 2026 09:47:41 +0000
Message-ID: <552280.c5314461366@nixpkgs.nixlore.dev>
In-Reply-To: <552280@nixpkgs.nixlore.dev>
References: <552280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552280#issuecomment-5314461366
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two things we can do here: (1) add the flags that deref hardlinks in our repart module or (2) get systemd to do this by default. 

@katexochen already did this for qemu-vm module: https://github.com/NixOS/nixpkgs/pull/395494
