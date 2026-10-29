From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adbfs-rootless: drop
Date: Thu, 29 Oct 2026 14:07:26 +0000
Message-ID: <523025.c6498892071@nixpkgs.nixlore.dev>
In-Reply-To: <523025@nixpkgs.nixlore.dev>
References: <523025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523025#issuecomment-6498892071
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use adbfs-rootless, as the name states, for rootless mouting Android filesystems without extra apps or the shit MTP. Not much different from mouting SFTP, fully integrated to Linux filesystem. What is the modern alternative now?

EDIT: Ok, apparently none. I either maintain fuse2 myself until the new spion's adbfs-rust works, or give up my setup entirely.
