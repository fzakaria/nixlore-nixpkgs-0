From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: fuse -> fuse3
Date: Mon, 01 Jun 2026 12:12:01 +0000
Message-ID: <526670.c4592452935@nixpkgs.nixlore.dev>
In-Reply-To: <526670@nixpkgs.nixlore.dev>
References: <526670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526670#issuecomment-4592452935
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> okay the unwrapped works with fsType = "fuse./run/current-system/sw/bin/gocryptfs", but not with "fuse.gocryptfs"

Yeah. I figured;-) Maybe we can patch that path in. But this definitely needs a proper VM test to ensure it won't regress.
