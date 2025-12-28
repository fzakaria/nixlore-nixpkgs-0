From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to disable STEP compression.
Date: Sun, 28 Dec 2025 08:41:31 +0000
Message-ID: <460055.c3694573657@nixpkgs.nixlore.dev>
In-Reply-To: <460055@nixpkgs.nixlore.dev>
References: <460055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460055#issuecomment-3694573657
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm that's odd, I tried an update this morning with compression disabled and it pulled it from cache and non compressed 3D models were there. How does your installation with the override look?

My bad, I was still loading my fork for the override, which caused the rebuilds. On nixpkgs proper it loads everything but the 3d packages from cache.
