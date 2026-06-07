From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: expose $abi / project unit id in pasthru
Date: Sun, 07 Jun 2026 21:06:42 +0000
Message-ID: <529237.c4644101450@nixpkgs.nixlore.dev>
In-Reply-To: <529237@nixpkgs.nixlore.dev>
References: <529237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529237#issuecomment-4644101450
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making it accessible from Nix would mean recomputing these values in Nix from scratch which may not be possible. Using `ghc --info` at drv build time to figure it out is completely fine and should work with cross as long as you remember to use `${ghc.targetPrefix}ghc`.
