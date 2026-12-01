From: "cfinn68916" <cfinn68916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overpass-api: init at 0-unstable-2026-10-29
Date: Tue, 01 Dec 2026 06:50:53 +0000
Message-ID: <595836.c7303350072@nixpkgs.nixlore.dev>
In-Reply-To: <595836@nixpkgs.nixlore.dev>
References: <595836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595836#issuecomment-7303350072
X-GitHub-Login: cfinn68916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the aforementioned tests as a separate commit for now (I'll squash them together later). The formatter was against the test `.osm.pbf` file (a binary data type), so I added an exemption in `ci/treefmt.nix`; Let me know if this is not the best way to fix that. Also, since the `test-data` directory contains OSM data (licensed under the ODbL), I would think that we need to specify that license somewhere.
