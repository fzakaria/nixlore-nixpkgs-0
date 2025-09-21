From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/network-interfaces: installs `host` instead of `bind` causing collisions when wanting to use other parts of `bind` (e.g. `dig`)
Date: Sun, 21 Sep 2025 19:07:47 +0000
Message-ID: <444898.c3316200130@nixpkgs.nixlore.dev>
In-Reply-To: <444898@nixpkgs.nixlore.dev>
References: <444898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444898#issuecomment-3316200130
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like that new option was introduced specifically to allow overriding `corePackages`, so I'll use that.
