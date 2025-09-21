From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/network-interfaces: installs `host` instead of `bind` causing collisions when wanting to use other parts of `bind` (e.g. `dig`)
Date: Sun, 21 Sep 2025 09:55:49 +0000
Message-ID: <444898.c3315886865@nixpkgs.nixlore.dev>
In-Reply-To: <444898@nixpkgs.nixlore.dev>
References: <444898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444898#issuecomment-3315886865
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is removing the whole `environment.corePackages` line. I don't think any script or service actually depends on these tools being available. They're just installed for convenience, but if they start causing trouble we should remove them.
