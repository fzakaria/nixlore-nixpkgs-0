From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distroshelf: 1.0.15 -> 1.3.0
Date: Tue, 24 Feb 2026 13:56:13 +0000
Message-ID: <468565.c3952068739@nixpkgs.nixlore.dev>
In-Reply-To: <468565@nixpkgs.nixlore.dev>
References: <468565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468565#issuecomment-3952068739
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now passing the `glib::SpawnFlags::SEARCH_PATH` flag to the VTE terminal in DistroShelf v1.4.5 (see https://github.com/ranfdev/DistroShelf/commit/155c02a73db91369606400f10d7474afbd3c7828). I've heard it works fine now, without having to patch vte
