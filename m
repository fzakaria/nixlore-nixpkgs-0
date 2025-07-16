From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] make-{iso9660-image,squashfs,system-tarball}: drop references to build closure
Date: Wed, 16 Jul 2025 09:47:09 +0000
Message-ID: <425700.c3077800362@nixpkgs.nixlore.dev>
In-Reply-To: <425700@nixpkgs.nixlore.dev>
References: <425700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425700#issuecomment-3077800362
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this would require bumping the [minimum supported Nix version](https://github.com/NixOS/nixpkgs/blob/master/lib/minver.nix) to 2.18, when [unsafeDiscardReferences was stabilised](https://github.com/NixOS/nix/commit/4999f42a70468b62f51afef98f8c4070c02659d8).
