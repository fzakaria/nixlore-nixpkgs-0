From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xen: mark qemu as hiPrio
Date: Fri, 05 Sep 2025 16:45:51 +0000
Message-ID: <440465.c3259041180@nixpkgs.nixlore.dev>
In-Reply-To: <440465@nixpkgs.nixlore.dev>
References: <440465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440465#issuecomment-3259041180
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative approach would be to rename qemu-system-i386 binary to qemu-system-xen or xen-qemu-system-i386 to avoid such collisions, but we would still want to keep the current name for compatibility with the current wiki, so this commit would still be relevant
