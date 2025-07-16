From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] make-{iso9660-image,squashfs,system-tarball}: drop references to build closure
Date: Wed, 16 Jul 2025 11:46:14 +0000
Message-ID: <425700.c3078215024@nixpkgs.nixlore.dev>
In-Reply-To: <425700@nixpkgs.nixlore.dev>
References: <425700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425700#issuecomment-3078215024
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That may be fine because it's a new feature. make-iso9660-image and friends are more critical pieces of infrastructure, so I think they should support the minimum required Nix version. See also https://github.com/NixOS/nixpkgs/pull/398444.

Pinging @Mic92 @infinisil
