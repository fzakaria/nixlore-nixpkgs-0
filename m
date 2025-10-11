From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: Fix RiscV cross-compilation
Date: Sat, 11 Oct 2025 10:56:45 +0000
Message-ID: <450961.c3393204402@nixpkgs.nixlore.dev>
In-Reply-To: <450961@nixpkgs.nixlore.dev>
References: <450961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450961#issuecomment-3393204402
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny My two cents: both approaches have pros and cons. In this case, since the patch comes from a well-maintained upstream (Debian Salsa) and is part of the repo history, the link should be stable enough. Using `fetchPatch` keeps the diff visible and avoids bloating the repo.

If the patch were from a temporary MR or personal fork, then bundling it would make sense — but here `fetchPatch` is the cleaner option, imho
