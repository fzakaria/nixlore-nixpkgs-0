From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] guestfs-tools: 1.52.3 -> 1.54.0, add nix+9p based variant
Date: Tue, 12 May 2026 15:03:25 +0000
Message-ID: <507367.c4431862323@nixpkgs.nixlore.dev>
In-Reply-To: <507367@nixpkgs.nixlore.dev>
References: <507367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507367#issuecomment-4431862323
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW this seems to work on aarch64-linux as well, the only thing I had to change is to copy over the `Image` from the kernel package since arm kernels don't have a `bzImage`.
