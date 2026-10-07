From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osm2pgsql,tilemaker: use lua5_5
Date: Wed, 07 Oct 2026 23:35:50 +0000
Message-ID: <571454.c6049012064@nixpkgs.nixlore.dev>
In-Reply-To: <571454@nixpkgs.nixlore.dev>
References: <571454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571454#issuecomment-6049012064
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think CMake comes with a `FindLua` cmake module, so that may not be the best place to look (ex. tilemaker just uses that builtin module). Better to just check release notes
