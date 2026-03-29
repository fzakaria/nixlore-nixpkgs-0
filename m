From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sun, 29 Mar 2026 09:24:13 +0000
Message-ID: <431820.c4149775832@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-4149775832
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Notarin](https://github.com/Notarin) Also doing some reaserch, the location changes in different languages, so I think it would be best to read registry values for the locations.

Uhhhh, I think that would be signing yourself up for some very unexpected behavior to be honest, but I don't know the purpose so I may be overly cautious here. If this is about installing/deploying/linking packages to windows from the store, then the languages defaults for "installation" shouldn't matter, we can follow the Windows convention and consistently inform windows of the programs entrypoint.

IOW, I think we should be pretty exclusively writing to the registry, not reading, for deploying/installation operations.
