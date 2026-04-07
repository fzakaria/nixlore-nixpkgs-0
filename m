From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] guestfs-tools: 1.52.3 -> 1.54.0, add nix+9p based variant
Date: Tue, 07 Apr 2026 04:49:07 +0000
Message-ID: <507367.c4196522209@nixpkgs.nixlore.dev>
In-Reply-To: <507367@nixpkgs.nixlore.dev>
References: <507367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507367#issuecomment-4196522209
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukts30 this PR is similar to yours at https://github.com/NixOS/nixpkgs/pull/467947, except it uses 9p to keep the rootfs image small. This way every time you bump nixpkgs you won't end up with a new large image in the nix store. I've tested basic functionality, using various tools from guestfs-tools. I'll fix the CI errors (caused by libguestfs version mismatch warning) and add aarch64 support. Meanwhile can you please review the changes so far?
