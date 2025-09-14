From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 14 Sep 2025 16:53:53 +0000
Message-ID: <442886.c3289685211@nixpkgs.nixlore.dev>
In-Reply-To: <442886@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#issuecomment-3289685211
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`_module.args` is considered preferred wherever possible (well strictly speaking, creating an actual option is usually even more preferable for the way some module args are misused), while `specialArgs` is quite niche IMO:

https://github.com/NixOS/nixpkgs/blob/eafcebdf2549472a2cd72e8aae32a55fd48520fd/lib/modules.nix#L88-L92

and can usually be worked around.
