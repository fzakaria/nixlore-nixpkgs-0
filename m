From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: migrate to use overlayfs
Date: Sun, 22 Nov 2026 21:47:01 +0000
Message-ID: <570566.c7086310194@nixpkgs.nixlore.dev>
In-Reply-To: <570566@nixpkgs.nixlore.dev>
References: <570566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570566#issuecomment-7086310194
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a good idea. I don't know if they are still filesystems without overlayfs support, but in case there are, we should deprecate those than in our changelog as supported filesystems for the nixos rootfs.
For our etc-overlay we use some mount beneath to atomically replace the overlay after an update.
