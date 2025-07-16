From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] make-{iso9660-image,squashfs,system-tarball}: drop references to build closure
Date: Wed, 16 Jul 2025 14:05:39 +0000
Message-ID: <425700.c3078774662@nixpkgs.nixlore.dev>
In-Reply-To: <425700@nixpkgs.nixlore.dev>
References: <425700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425700#issuecomment-3078774662
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaik the presents of this attribute doesn't prevent nix 2.3 from building these images - it might not able to substitute from nixos.org but I think that's an acceptable breakage because the substitution of still maintained nix versions will be vastly improved. Regarding the version bump, I don't know if requiring a certain nix version is meaningful at all anymore with the presents of forks. We might rather need feature checks... but I think this discussion shouldn't be done here and is out of scope for this pull request.
