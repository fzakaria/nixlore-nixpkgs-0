From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Sun, 31 May 2026 06:25:26 +0000
Message-ID: <526161.c4585919320@nixpkgs.nixlore.dev>
In-Reply-To: <526161@nixpkgs.nixlore.dev>
References: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161#issuecomment-4585919320
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CryFS is not planning on adding fuse3 support for the 1.x branch. We can probably drop it until the 2.0 rust rewrite is released, but given our previous removal of ecryptfs, we would really be reducing the amount of options users have to create encrypted volumes.

See: https://github.com/cryfs/cryfs/issues/419
