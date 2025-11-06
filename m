From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.radish-bdd: 0.18.2 -> 0.18.3
Date: Thu, 06 Nov 2025 17:58:46 +0000
Message-ID: <459055.c3498652092@nixpkgs.nixlore.dev>
In-Reply-To: <459055@nixpkgs.nixlore.dev>
References: <459055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459055#issuecomment-3498652092
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther i took an other look at the failures it seems like a lot but its all the same swh package and they seem to fail for a very unrelated click issue (radish-bdd does not use click at all) and the aws stuff which fails also in older release of radish-bdd seems to be an very unrelated itertools._tee issue 

So @wolfgangwalther what is the reason to not merged this?
