From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetch{url,zip}: use basename of URL without the query string as the default derivation name
Date: Fri, 20 Mar 2026 03:29:19 +0000
Message-ID: <500862.c4095203407@nixpkgs.nixlore.dev>
In-Reply-To: <500862@nixpkgs.nixlore.dev>
References: <500862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500862#issuecomment-4095203407
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be fair, that's an inherent design of nix - _all_ derivations are of the format [hash]-[name], it's just that we don't vary the [name]. Theoretically this reduces rebuilds if the source url were to change, but practically we get bit by FOD moments and we usually want the rebuild, actually...
