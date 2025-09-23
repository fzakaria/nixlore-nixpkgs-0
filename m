From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/network-interfaces: installs `host` instead of `bind` causing collisions when wanting to use other parts of `bind` (e.g. `dig`)
Date: Tue, 23 Sep 2025 15:45:45 +0000
Message-ID: <444898.c3324585624@nixpkgs.nixlore.dev>
In-Reply-To: <444898@nixpkgs.nixlore.dev>
References: <444898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444898#issuecomment-3324585624
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be happy if we removed those tools from corePackages. corePackages should be as small as possible in my opinion.
