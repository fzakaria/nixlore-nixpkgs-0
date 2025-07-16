From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] make-{iso9660-image,squashfs,system-tarball}: drop references to build closure
Date: Wed, 16 Jul 2025 14:19:04 +0000
Message-ID: <425700.c3078823557@nixpkgs.nixlore.dev>
In-Reply-To: <425700@nixpkgs.nixlore.dev>
References: <425700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425700#issuecomment-3078823557
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Afaik the presents of this attribute doesn't prevent nix 2.3 from building these images

We should make sure that's true before merging this then: can Nix 2.3 (*without* the `discard-references` experimental feature) build the NixOS ISO image from this PR? If so, the version bump discussion is indeed out of scope.
