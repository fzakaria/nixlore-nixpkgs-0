From: "mrjbq7" <mrjbq7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Wed, 21 Oct 2026 23:11:30 +0000
Message-ID: <573955.c6328621578@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6328621578
X-GitHub-Login: mrjbq7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I realized that after the fact (decided to use my power to read for once; deploy does bootstraps everything and the current Nix builder calls it after setting things). Sorry about that.

The deploy tool has cached staging images for common configurations (e.g., io, or io+ui, io+ui+math) so once they are created they can be re-used.  Which speeds up deploy (compiling Factor vocabularies to an output executable).  This has always been an area that's had less focus than running Factor vocabularies inside of a Factor instance typically executed e.g., by ``./factor``.
