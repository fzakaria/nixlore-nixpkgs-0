From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnused: set enableParallelBuilding
Date: Sat, 28 Nov 2026 04:11:54 +0000
Message-ID: <594341.r6095713929@nixpkgs.nixlore.dev>
In-Reply-To: <594341@nixpkgs.nixlore.dev>
References: <594341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594341#pullrequestreview-6095713929
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

we're rather surprised this is a noticeable "performance gap" compared to say, the painfully slow configure script, but sure, no harm. binaries are identical modulo store paths to self before and after.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
