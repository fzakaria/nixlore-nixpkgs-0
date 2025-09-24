From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bbox: init at 0.6.2; t-rex: drop
Date: Wed, 24 Sep 2025 14:30:44 +0000
Message-ID: <445739.c3328836831@nixpkgs.nixlore.dev>
In-Reply-To: <445739@nixpkgs.nixlore.dev>
References: <445739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445739#issuecomment-3328836831
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd appreciate some help testing bbox works as I don't fully understand it's perpose. I guess it's a fully DIY-able mapping stack? Like DIY Google Maps or OSM?

it's part of it, it's a tile server, so the server part of a on-premise vector tile mapping service. Basically, you need to connect it either to a postgis db or a mbtiles file.  You can check that the endpoints works correctly by adding them as sources in qgis.
