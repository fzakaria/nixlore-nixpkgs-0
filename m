From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] make-{iso9660-image,squashfs,system-tarball}: drop references to build closure
Date: Wed, 16 Jul 2025 11:39:29 +0000
Message-ID: <425700.c3078197554@nixpkgs.nixlore.dev>
In-Reply-To: <425700@nixpkgs.nixlore.dev>
References: <425700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425700#issuecomment-3078197554
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unsafeDiscardReferences.out = true;` has been used in `repart-image.nix` since Sep 2024 (https://github.com/NixOS/nixpkgs/pull/343252) so I'm not sure if the minimum supported version needs to be bumped to be able to use it
