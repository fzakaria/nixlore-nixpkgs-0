From: "igorcafe" <igorcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `mkLibretroCore`: make `retroarch` dependency optional
Date: Mon, 31 Aug 2026 20:06:50 +0000
Message-ID: <527255.c5483865502@nixpkgs.nixlore.dev>
In-Reply-To: <527255@nixpkgs.nixlore.dev>
References: <527255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527255#issuecomment-5483865502
X-GitHub-Login: igorcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing it helps avoiding "cache misses", right?
Because if a core haven't changed, but `retroarch-bare` updates, the derivation changes.

We migrated libretro to `pkgs/by-name/libretroPackages`.
I think that is a useful option we might use in future... 
If you update your PR, I'll review and test it and ask someone to merge it.
