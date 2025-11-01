From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warnAlias -> lib.warnings.warnAlias
Date: Sat, 01 Nov 2025 22:56:48 +0000
Message-ID: <457656.r3407817153@nixpkgs.nixlore.dev>
In-Reply-To: <457656@nixpkgs.nixlore.dev>
References: <457656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457656#pullrequestreview-3407817153
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather not codify this hack as public API with stability promises; it’s a temporary convenience to work around awkward Nix behaviour and the interaction between the imperfect script’s simple logic and existing aliases affected by the lack of structure in our package set. I’d expect structured aliases to handle this differently.
