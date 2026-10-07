From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] muon: 0.5.0 -> 0.7.0
Date: Wed, 07 Oct 2026 08:45:03 +0000
Message-ID: <570533.c6034328323@nixpkgs.nixlore.dev>
In-Reply-To: <570533@nixpkgs.nixlore.dev>
References: <570533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570533#issuecomment-6034328323
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the patch to make `ar` work on nixpkgs' darwin should be the smallest required change now, and it works on both linux & darwin. I've tried to build & test `muon` with homebrew dependencies, and the `/usr/bin/ar` archiver doesn't need this patch, so it seems to be nixpkgs-specific.
