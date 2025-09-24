From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.11.0 -> 3.11.4
Date: Wed, 24 Sep 2025 08:40:45 +0000
Message-ID: <445492.c3327237734@nixpkgs.nixlore.dev>
In-Reply-To: <445492@nixpkgs.nixlore.dev>
References: <445492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445492#issuecomment-3327237734
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, would you please resolve the conflict caused by merging #436151 ?

@imincik No problem, done :-)



> ❌ 20 packages failed to build:

Folium has PR opened already to fix it, osmnx and msticpy are broken by folium. The geoarrow packages are broken on master IIRC (I didn't check).

So I think this can be merged right now :-)
