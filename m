From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gdal: 3.11.4 -> 3.12.0
Date: Mon, 15 Dec 2025 10:07:16 +0000
Message-ID: <462971.c3654811190@nixpkgs.nixlore.dev>
In-Reply-To: <462971@nixpkgs.nixlore.dev>
References: <462971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462971#issuecomment-3654811190
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "python3Packages.rasterio: use non-Python gdal" is interesting fix. Can you please explain to me why it fixes rasterio issues

It doesn't fix anything.
But I noticed that rasterio doesn't do `import gdal` anywhere. It is compiled against the library.
